# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
    imports =
	[ # Include the results of the hardware scan.
	./hardware-configuration.nix
	];
    hardware.i2c.enable = true;
    services.xserver.displayManager.lightdm.enable = false;
# Use the systemd-boot EFI boot loader.

    boot.loader = {
	limine = {
	enable = true;
	style.wallpapers = [
		/boot/miku.png
	];
	};
	efi.canTouchEfiVariables = true;
    };


# Use latest kernel.
    boot.kernelPackages = pkgs.linuxPackages_latest;

    networking.hostName = "nixos"; # Define your hostname.
# Configure network connections interactively with nmcli or nmtui.
	networking.networkmanager.enable = true;

# Set your time zone.
    time.timeZone = "Europe/London";

# Configure network proxy if necessary
# networking.proxy.default = "http://user:password@proxy:port/";
# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

# Select internationalisation properties.
 i18n.defaultLocale = "en_US.UTF-8";
 console = {
#   font = "Lat2-Terminus16";
   keyMap = "uk";
#   useXkbConfig = true; # use xkb.options in tty.
 };

# Enable the X11 windowing system.
    services.xserver.enable = true;




# Configure keymap in X11
# services.xserver.xkb.layout = "uk"; services.xserver.xkb.options = "caps:escape";
# services.xserver.xkb.options = "eurosign:e,caps:escape";

# Enable CUPS to print documents.
    services.avahi = {
	enable = true;
	nssmdns4 = true;
	openFirewall = true;
    };

    services.printing = {
	enable = true;
	drivers = with pkgs; [
	    cups-filters
		cups-browsed
		hplip
		#hplipWithPlugin
	];
    };


# Enable sound.
# services.pulseaudio.enable = true;
# OR
    services.pipewire = {
	enable = true;
	pulse.enable = true;
    };

# Enable touchpad support (enabled default in most desktopManager).
    services.libinput.enable = true;

# Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.thea = {
	isNormalUser = true;
	extraGroups = [ "wheel" "input" ]; # Enable ‘sudo’ for the user.
	    packages = with pkgs; [
	    tree
	    ];
    };

# Enable Plasma
#services = {desktopManager.plasma6.enable = true;
#displayManager.plasma-login-manager.enable = false;};

    programs.firefox.enable = true;
    programs.foot = {
	enable = true;
	theme = "rose-pine";
	settings = {
		main = {
			font = "monospace:size=10";
		};
	};
    };
# List packages installed in system profile.
# You can use https://search.nixos.org/ to find more packages (and options).
    environment.systemPackages = with pkgs; [
#cli editors
	vim # Do not forget to add an editor to edit configuration.nix! 
	    neovim
#cli utilities	
	    wget
	    git
	    tmux
	    zip
	    unzip
	    gh
	    forgejo-cli
	    mpv
	    brightnessctl
	    ddcutil #brightness of external monitor
	    imagemagick
	    yt-dlp
	    fbida #images in terminal
	    libsixel
#TUIs
	    lynx
	    ncdu
	    nchat
	    cava
	    htop
	    youtube-tui
	    w3m
#progamming languages
	    python3
	    gcc
#rust stuff
	    cargo
	    rustc
	    rustup
#WM/DEs
	    niri
	    sway
#WM stuff
	    hyprlock
	    swaybg
	    awww
	    waybar
	    wofi
	    fuzzel
	    xwayland-satellite
	    gamescope
#games
	    chess-tui
	    prismlauncher
	    nethack
	    crawl
#gui apps
	    #foot
	    #chromium
	    inkscape
	    libreoffice-qt
	    imv
	    libresprite
	    pcmanfm
#spell checkers
	    hunspell
	    hunspellDicts.en_GB-ize
#very essential
	    fastfetch
	    hyfetch
	    uwuify
	    cbonsai
	    cmatrix
	    pipes
	    asciiquarium
	    cowsay
	    lolcat
	    asciimol
	    catgirldownloader
	    ];
    fonts = {
	packages = with pkgs; [
	    nerd-fonts.jetbrains-mono
		font-awesome
	];
	fontconfig = {
	    defaultFonts = {
		monospace = [ "JetBrainsMono NFM" ];
	    };
	};
    };
    programs.bash.shellAliases = {
	l = "ls -alh";
	ll = "ls -l";
	ls = "ls --color=tty";
	la = "ls -A";
	cp = "cp -i";
	mv = "mv -i";
	mc = "gamescope -f --force-grab-cursor --backend sdl -- prismlauncher";
    };

    system.autoUpgrade.enable = true;
    system.autoUpgrade.allowReboot = true;



# Some programs need SUID wrappers, can be configured further or are
# started in user sessions.
    programs.mtr.enable = true;
    programs.gnupg.agent = {
	enable = true;
	enableSSHSupport = true;
    };

# List services that you want to enable:

# Enable the OpenSSH daemon.
    services.openssh.enable = true;

# Open ports in the firewall.
# networking.firewall.allowedTCPPorts = [ ... ];
# networking.firewall.allowedUDPPorts = [ ... ];
# Or disable the firewall altogether.
    networking.firewall.enable = false;
#
# Copy the NixOS configuration file and link it from the resulting system
# (/run/current-system/configuration.nix). This is useful in case you
# accidentally delete configuration.nix.
    system.copySystemConfiguration = true;

# This option defines the first version of NixOS you have installed on this particular machine,
# and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
#
# Most users should NEVER change this value after the initial install, for any reason,
# even if you've upgraded your system to a new NixOS release.
#
# This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
# so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
# to actually do that.
#
# This value being lower than the current NixOS release does NOT mean your system is
# out of date, out of support, or vulnerable.
#
# Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
# and migrated your data accordingly.
#
# For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
    system.stateVersion = "26.05"; # Did you read the comment?

}

