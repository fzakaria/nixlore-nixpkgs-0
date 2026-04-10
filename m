From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 07:48:46 +0000
Message-ID: <498612.c4222031783@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4222031783
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498612`
Commit: `d2cea2ff7b3e5ae6bbfb9c16c50bf1c9acf71b7e`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 23 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open, linuxKernel.packages.linux_5_10.nvidia_x11_production_open, linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open, linuxKernel.packages.linux_5_15.nvidia_x11_production_open, linuxKernel.packages.linux_5_15.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 280 packages built:

- adapta-gtk-theme
- bottles
- bottles-unwrapped
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cage
- cagebreak
- cambalache
- casilda
- casilda.dev
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- dwl
- dwl.man
- edopro
- egl-gbm
- egl-gbm.dev
- egl-wayland
- egl-wayland.dev
- egl-wayland2
- egl-wayland2.dev
- egl-x11
- egl-x11.dev
- gamescope
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grimblast
- gwe
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- kara
- kde-rounded-corners
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-login-manager
- kdePackages.plasma-login-manager.debug
- kdePackages.plasma-login-manager.dev
- kdePackages.plasma-login-manager.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-setup
- kdePackages.plasma-setup.debug
- kdePackages.plasma-setup.dev
- kdePackages.plasma-setup.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma-workspace.sessions
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- labwc
- labwc.doc
- labwc.man
- linux-wallpaperengine
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11, linuxPackages.nvidia_x11_beta, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production, linuxPackages_latest.nvidia_x11, linuxPackages_latest.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production, linuxPackages_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_beta, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production, linuxPackages_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production, linuxPackages_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11.bin, linuxPackages.nvidia_x11_beta.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin, linuxPackages_latest.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_beta.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin, linuxPackages_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_beta.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin, linuxPackages_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_beta.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin, linuxPackages_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_beta.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11.firmware, linuxPackages.nvidia_x11_beta.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware, linuxPackages_latest.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_beta.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware, linuxPackages_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_beta.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware, linuxPackages_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_beta.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware, linuxPackages_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_beta.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11.lib32, linuxPackages.nvidia_x11_beta.lib32, linuxPackages.nvidia_x11_latest.lib32, linuxPackages.nvidia_x11_production.lib32, linuxPackages_latest.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_beta.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32, linuxPackages_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_beta.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32, linuxPackages_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_beta.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32, linuxPackages_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_beta.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11.modsrc (linuxKernel.packages.linux_6_1.nvidia_x11.modsrc, linuxPackages.nvidia_x11_beta.modsrc, linuxPackages.nvidia_x11_latest.modsrc, linuxPackages.nvidia_x11_production.modsrc, linuxPackages_latest.nvidia_x11.modsrc, linuxPackages_latest.nvidia_x11_beta.modsrc, linuxPackages_latest.nvidia_x11_latest.modsrc, linuxPackages_latest.nvidia_x11_production.modsrc, linuxPackages_xanmod.nvidia_x11.modsrc, linuxPackages_xanmod.nvidia_x11_beta.modsrc, linuxPackages_xanmod.nvidia_x11_latest.modsrc, linuxPackages_xanmod.nvidia_x11_production.modsrc, linuxPackages_xanmod_latest.nvidia_x11.modsrc, linuxPackages_xanmod_latest.nvidia_x11_beta.modsrc, linuxPackages_xanmod_latest.nvidia_x11_latest.modsrc, linuxPackages_xanmod_latest.nvidia_x11_production.modsrc, linuxPackages_xanmod_stable.nvidia_x11.modsrc, linuxPackages_xanmod_stable.nvidia_x11_beta.modsrc, linuxPackages_xanmod_stable.nvidia_x11_latest.modsrc, linuxPackages_xanmod_stable.nvidia_x11_production.modsrc, linuxPackages_zen.nvidia_x11.modsrc, linuxPackages_zen.nvidia_x11_beta.modsrc, linuxPackages_zen.nvidia_x11_latest.modsrc, linuxPackages_zen.nvidia_x11_production.modsrc)
- linuxPackages.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535, linuxPackages_latest.nvidia_x11_legacy535, linuxPackages_xanmod.nvidia_x11_legacy535, linuxPackages_xanmod_latest.nvidia_x11_legacy535, linuxPackages_xanmod_stable.nvidia_x11_legacy535, linuxPackages_zen.nvidia_x11_legacy535)
- linuxPackages.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin, linuxPackages_latest.nvidia_x11_legacy535.bin, linuxPackages_xanmod.nvidia_x11_legacy535.bin, linuxPackages_xanmod_latest.nvidia_x11_legacy535.bin, linuxPackages_xanmod_stable.nvidia_x11_legacy535.bin, linuxPackages_zen.nvidia_x11_legacy535.bin)
- linuxPackages.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware, linuxPackages_latest.nvidia_x11_legacy535.firmware, linuxPackages_xanmod.nvidia_x11_legacy535.firmware, linuxPackages_xanmod_latest.nvidia_x11_legacy535.firmware, linuxPackages_xanmod_stable.nvidia_x11_legacy535.firmware, linuxPackages_zen.nvidia_x11_legacy535.firmware)
- linuxPackages.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32, linuxPackages_latest.nvidia_x11_legacy535.lib32, linuxPackages_xanmod.nvidia_x11_legacy535.lib32, linuxPackages_xanmod_latest.nvidia_x11_legacy535.lib32, linuxPackages_xanmod_stable.nvidia_x11_legacy535.lib32, linuxPackages_zen.nvidia_x11_legacy535.lib32)
- linuxPackages.nvidia_x11_legacy535.modsrc (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.modsrc, linuxPackages_latest.nvidia_x11_legacy535.modsrc, linuxPackages_xanmod.nvidia_x11_legacy535.modsrc, linuxPackages_xanmod_latest.nvidia_x11_legacy535.modsrc, linuxPackages_xanmod_stable.nvidia_x11_legacy535.modsrc, linuxPackages_zen.nvidia_x11_legacy535.modsrc)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta, linuxPackages_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod.nvidia_x11_vulkan_beta, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta, linuxPackages_zen.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin, linuxPackages_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin, linuxPackages_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware, linuxPackages_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware, linuxPackages_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32, linuxPackages_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32, linuxPackages_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages.nvidia_x11_vulkan_beta.modsrc (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.modsrc, linuxPackages_latest.nvidia_x11_vulkan_beta.modsrc, linuxPackages_xanmod.nvidia_x11_vulkan_beta.modsrc, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.modsrc, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.modsrc, linuxPackages_zen.nvidia_x11_vulkan_beta.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open, linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open, linuxKernel.packages.linux_6_12.nvidia_x11_production_open, linuxKernel.packages.linux_6_12.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open, linuxPackages.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_beta_open, linuxPackages_latest.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open, linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open, linuxPackages_xanmod.nvidia_x11_latest_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open, linuxPackages_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- mangowc
- marble-shell-theme
- matrix-gtk-theme
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
- mojave-gtk-theme
- mpvpaper
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter48 (pantheon.mutter)
- mutter48.debug (pantheon.mutter.debug)
- mutter48.dev (pantheon.mutter.dev)
- mutter48.devdoc (pantheon.mutter.devdoc)
- mutter48.man (pantheon.mutter.man)
- nero-umu
- nixpkgs-manual
- nordic
- nordic.sddm
- nwg-panel
- nwg-panel.dist
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- phoc
- phosh
- phosh-mobile-settings
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile.dist
- river
- river-classic
- river-classic.man
- river.man
- rivercarro
- scenefx
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- swayfx-unwrapped.debug
- themechanger
- tinywl
- tokyonight-gtk-theme
- utterly-nord-plasma
- vimix-gtk-themes
- wayback-x11
- waybox
- wayfire
- wayfire.man
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.wf-shell.man
- waywall
- weston
- wiliwili
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_18
- wlroots_0_18.examples
- wlroots_0_19
- wlroots_0_19.examples
- wlroots_0_20
- wlroots_0_20.examples
- x11docker
- xdg-desktop-portal-hyprland
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite
- xwayland-satellite.man

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                                 ^~~~~~~~~~~~~
      |                                                                                                 SCallstackFrameInfo
/build/borders-plus-plus/main.cpp:48:57: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/borders-plus-plus/globals.hpp:3,
                 from /build/borders-plus-plus/main.cpp:12:
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/main.cpp:48:81: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                 |
      |                                                                                 pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.csgo-vulkan-fix
<pre>[K~~~~~~~~~~~~~~~
  130 |
      |
  131 |         static auto* const RESX   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_w&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  132 |         static auto* const RESY   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_h&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  133 |         static auto* const PCLASS = (Hyprlang::STRING const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:class&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  134 |
      |
  135 |         g_appConfigs.emplace_back(SAppConfig{.szClass = *PCLASS, .res = Vector2D{(int)**RESX, (int)**RESY}});
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  136 |     });
      |     ~
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprbars
<pre>      |                                                           pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
/build/hyprbars/main.cpp:154:103: error: &#x27;SCallbackInfo&#x27; has not been declared; did you mean &#x27;SCallstackFrameInfo&#x27;?
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                                       ^~~~~~~~~~~~~
      |                                                                                                       SCallstackFrameInfo
/build/hyprbars/main.cpp:154:58: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/hyprbars/main.cpp:154:87: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                       |
      |                                                                                       pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:79: CMakeFiles/hyprbars.dir/BarPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:121: CMakeFiles/hyprbars.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>In file included from /build/hyprexpo/ExpoGesture.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:79: CMakeFiles/hyprexpo.dir/ExpoGesture.cpp.o] Error 1
In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
/build/hyprfocus/main.cpp:16:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   16 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>[4/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/y56is5mi61lm904hrrd4imdkkzy93asz-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/df6d1ggswpdwjyj36zwh93ayhvn0nnpk-glm-1.0.2/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland -I/nix/store/xmv0ji406b068ibnf6vkd4bdm1jmw2j0-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/v80mz1n174rg596kq70cnlhnn4aswy2m-hyprcursor-0.1.13-dev/include -I/nix/store/4is5fg3j7sbibjrh389si9dp150abqyw-hyprgraphics-0.5.0-dev/include -I/nix/store/48pmfv4n96a85j0ljasdkajdpy0psbma-hyprlang-0.6.8-dev/include -I/nix/store/njn132drp4s5w4xy0227gmy2ia8x060d-hyprutils-0.12.0-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:5:10: fatal error: src/managers/HookSystemManager.hpp: No such file or directory
    5 | #include &quot;src/managers/HookSystemManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[5/14] Compiling C++ object src/libhyprgrass.so.p/GestureManager.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/GestureManager.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/y56is5mi61lm904hrrd4imdkkzy93asz-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/df6d1ggswpdwjyj36zwh93ayhvn0nnpk-glm-1.0.2/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland -I/nix/store/xmv0ji406b068ibnf6vkd4bdm1jmw2j0-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/v80mz1n174rg596kq70cnlhnn4aswy2m-hyprcursor-0.1.13-dev/include -I/nix/store/4is5fg3j7sbibjrh389si9dp150abqyw-hyprgraphics-0.5.0-dev/include -I/nix/store/48pmfv4n96a85j0ljasdkajdpy0psbma-hyprlang-0.6.8-dev/include -I/nix/store/njn132drp4s5w4xy0227gmy2ia8x060d-hyprutils-0.12.0-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:2:
../src/HyprLogger.hpp:2:10: fatal error: hyprland/src/debug/Log.hpp: No such file or directory
    2 | #include &lt;hyprland/src/debug/Log.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[9/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
In file included from /build/hyprscrolling/Scrolling.cpp:1:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:79: CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/hyprscrolling/main.cpp:20:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:107: CMakeFiles/hyprscrolling.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprscrolling.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprtrails
<pre>  140 |     g_pGlobalState-&gt;trailShader.setUniformMatrix3fv(SHADER_PROJ, 1, GL_FALSE, glMatrix.getMatrix());
      |                     ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:249:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  249 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_GRADIENT], thisboxopengl.x, thisboxopengl.y, thisboxopengl.w, thisboxopengl.h);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:250:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  250 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_COLOR], COLOR.r, COLOR.g, COLOR.b, COLOR.a);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:256:43: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  256 |     glVertexAttribPointer(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB], 2, GL_FLOAT, GL_FALSE, 0, (float*)points.data());
      |                                           ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:258:47: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  258 |     glEnableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                               ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:278:48: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  278 |     glDisableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                                ^~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprwinwrap
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprwinwrap/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprwinwrap.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprwinwrap.dir/main.cpp.o
/build/hyprwinwrap/main.cpp:15:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprwinwrap.dir/build.make:93: CMakeFiles/hyprwinwrap.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprwinwrap.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.xtra-dispatchers
<pre>   47 |         focusState-&gt;fullWindowFocus(PWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/xtra-dispatchers/main.cpp:47:36: note: there is 1 candidate
In file included from /build/xtra-dispatchers/main.cpp:10:
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/0clhl39xf8h4ca2f8xlkxf255qq5zv0m-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

kdePackages.sierra-breeze-enhanced
<pre>  Target &quot;kcm_sierrabreezeenhanceddecoration&quot; links to:

    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_map_external.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_user_channel.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_map_external.o
make[4]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_map_external.o
make[4]: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

python314Packages.qtile-extras
<pre>
test/layout/decorations/test_border_decorations.py: 9 warnings
test/popup/test_menu.py: 1 warning
test/popup/test_toolkit.py: 4 warnings
test/widget/test_syncthing.py: 5 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 7 warnings
  /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=575) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layout/decorations/test_border_decorations.py: 14 warnings
test/widget/test_wordclock.py: 3 warnings
  /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=572) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_currentlayouticon.py::test_currentlayouticon_missing_icon[1-x11-layout_list0] - assert []
====== 1 failed, 350 passed, 1 skipped, 2 xfailed, 222 warnings in 28.10s ======
Default terminal has not been found.</pre>

tuxclocker-nvidia-plugin
<pre>  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                          ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:156:69: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 2)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                                                  ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getCoreClockWrite(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:231:41: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                          ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:231:61: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                                              ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getVoltageOffset(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:780:45: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                          ~~~~~~~~~~~~~~~~~~~^~~~~~
../src/plugins/Nvidia.cpp:780:72: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                                                     ~~~~~~~~~~~~~~~~~~~^~~~~~
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
