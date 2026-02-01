From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: fix reproducibility
Date: Sun, 01 Feb 2026 15:50:27 +0000
Message-ID: <485918.c3831263305@nixpkgs.nixlore.dev>
In-Reply-To: <485918@nixpkgs.nixlore.dev>
References: <485918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485918#issuecomment-3831263305
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests:
- nftables.passthru.tests.firewall-nftables: **fail** (but it was already failing before)
- nftables.passthru.tests.nat.standalone: pass
- nftables.passthru.tests.nat.firewall: pass
- nixosTests.ulogd: pass
- nixosTests.nix-daemon-firewall: pass
- nixosTests.firewalld: pass
- nixosTests.networking.networkd.sit-6in4: pass
- nixosTests.networking.networkd.sit-fou: pass
- nixosTests.networking.networkd.ipip-4in6: **hangs(?)**
- nixosTests.networking.networkd.ipip: pass
- nixosTests.networking.scripted.sit-6in4: pass
- nixosTests.networking.scripted.sit-fou: pass
- nixosTests.networking.scripted.ipip-4in6: **hangs(?)**
- nixosTests.networking.scripted.ipip: pass
- nixosTests.dublin-traceroute: pass
- nixosTests.wireguard.wireguard-wg-quick-nftables-linux-latest: pass
- nixosTests.wireguard.wireguard-wg-quick-nftables-linux-6_12: pass
- nixosTests.firezone: skip (unfree; not tested)
- nixosTests.incus.all: pass
- nixosTests.fail2ban: pass
- nixosTests.upnp.nftables: pass
- nixosTests.agnos.nftables: pass

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485918`
Commit: `9d34742db2d06ad1a159550a4afabca510a011aa`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.batchd-libvirt.doc
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- htcondor

  :x: 52 packages failed to build:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- houdini
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- kdePackages.sierra-breeze-enhanced
- kdePackages.waylib
- kdePackages.waylib.dev
- libayatana-common
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- qmenumodel
- qmenumodel.dev

  :white_check_mark: 645 packages built:

- CuboCore.coretoppings
- adapta-gtk-theme
- ags_1
- airgeddon
- airlift
- airlift.dist
- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- appgate-sdp
- appvm
- apx
- apx-gui
- arma3-unix-launcher
- astal.network
- autosuspend
- autosuspend.dist
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- better-control
- blueman
- bottles
- bottles-unwrapped
- bs-manager
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-session
- budgie-session.debug
- budgie-session.man
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- buildah
- buildah.man
- cage
- cagebreak
- cambalache
- casilda
- casilda.dev
- charliecloud
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- clatd
- claws-mail
- claws-mail.dev
- clickable
- clickable.dist
- clight
- cloudflare-warp
- cobang
- code-nautilus
- collectd
- collision
- copacetic
- cri-o
- cri-o.man
- criu
- criu.dev
- criu.man
- crun
- dbmonster
- dbus-test-runner
- deskflow
- devcontainer
- diffoscope
- diffoscope.dist
- diffoscope.man
- dnsmasq
- dnsname-cni
- docker
- docker-gc
- docker-language-server
- docker-machine-kvm2
- docker-sbom
- docker-vackup
- dropbox-cli
- dropbox-cli.nautilusExtension
- dwl
- dwl.man
- easyroam-connect-desktop
- eduvpn-client
- eduvpn-client.dist
- eiciel
- eiciel.nautilusExtension
- eloquent
- faugus-launcher
- fdroidserver
- fdroidserver.dist
- field-monitor
- file-roller
- firewalld
- firewalld-gui
- fn-cli
- fprintd-tod
- fprintd-tod.devdoc
- fractal
- game-rs
- gamescope
- gefyra
- gnome-applets
- gnome-bluetooth
- gnome-bluetooth.dev
- gnome-bluetooth.devdoc
- gnome-bluetooth.man
- gnome-boxes
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-initial-setup
- gnome-music
- gnome-network-displays
- gnome-panel-with-modules
- gnome-photos
- gnome-photos.installedTests
- gnome-power-manager
- gnome-remote-desktop
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-settings-daemon48
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-terminal
- gnome-tweaks
- gnome-usage
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- grimblast
- guestfs-tools
- haskellPackages.gi-nm
- haskellPackages.gi-nm.doc
- hci
- hdrop
- hercules-ci-agent
- heroic
- heroic-unwrapped
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- ifwifi
- input-leap
- insync-nautilus
- itch
- jami
- k3s
- k3s_1_32
- k3s_1_33
- k3s_1_35
- kaffeine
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
- kdePackages.kongress
- kdePackages.kongress.debug
- kdePackages.kongress.dev
- kdePackages.kongress.devtools
- kdePackages.kosmindoormap
- kdePackages.kosmindoormap.debug
- kdePackages.kosmindoormap.dev
- kdePackages.kosmindoormap.devtools
- kdePackages.kpublictransport
- kdePackages.kpublictransport.debug
- kdePackages.kpublictransport.dev
- kdePackages.kpublictransport.devtools
- kdePackages.krohnkite
- kdePackages.ksystemstats
- kdePackages.ksystemstats.debug
- kdePackages.ksystemstats.dev
- kdePackages.ksystemstats.devtools
- kdePackages.ktrip
- kdePackages.ktrip.debug
- kdePackages.ktrip.dev
- kdePackages.ktrip.devtools
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.networkmanager-qt
- kdePackages.networkmanager-qt.debug
- kdePackages.networkmanager-qt.dev
- kdePackages.networkmanager-qt.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-nm
- kdePackages.plasma-nm.debug
- kdePackages.plasma-nm.dev
- kdePackages.plasma-nm.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-vault
- kdePackages.plasma-vault.debug
- kdePackages.plasma-vault.dev
- kdePackages.plasma-vault.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.qrca
- kdePackages.qrca.debug
- kdePackages.qrca.dev
- kdePackages.qrca.devtools
- kdePackages.qwlroots
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- kodiPackages.steam-launcher
- krunvm
- labwc
- labwc.doc
- labwc.man
- libei
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libnma
- libnma-gtk4
- libnma-gtk4.dev
- libnma-gtk4.devdoc
- libnma.dev
- libnma.devdoc
- libqtdbusmock
- libqtdbustest
- librenms
- libsForQt5.accounts-qml-module
- libsForQt5.accounts-qml-module.doc
- libsForQt5.kdelibs4support
- libsForQt5.kdelibs4support.dev
- libsForQt5.qtcurve
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- localsearch
- solaar.udev (logitech-udev-rules)
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri-action-api
- lomiri.lomiri-action-api.dev
- lomiri.lomiri-action-api.doc
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-history-service
- lomiri.lomiri-history-service.dev
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.u1db-qt
- lomiri.u1db-qt.dev
- lomiri.u1db-qt.doc
- lomiri.u1db-qt.examples
- lutris
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- mangowc
- marble-shell-theme
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-power-manager
- mate.mate-power-manager.man
- mate.mate-tweak
- mate.mate-tweak.dist
- matrix-gtk-theme
- mgmt
- minigalaxy
- minigalaxy.dist
- minikube
- miniupnpd-nftables
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
- mixxx
- mojave-gtk-theme
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter48
- mutter48.debug
- mutter48.dev
- mutter48.devdoc
- mutter48.man
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- nero-umu
- networkmanager
- networkmanager-fortisslvpn
- networkmanager-iodine
- networkmanager-l2tp
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-ssh
- networkmanager-sstp
- networkmanager-strongswan
- networkmanager-vpnc
- networkmanager.dev
- networkmanager.devdoc
- networkmanager.doc
- networkmanager.man
- networkmanager_dmenu
- networkmanagerapplet
- networkmanagerapplet.man
- nftables
- nixpkgs-manual
- nmgui
- nordic
- nordic.sddm
- nwg-panel
- nwg-panel.dist
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- opengamepadui
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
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
- papers
- papers.dev
- papers.devdoc
- perl5Packages.SysVirt
- perl5Packages.SysVirt.devdoc
- phoc
- phosh
- phosh-mobile-settings
- pipework
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- playonlinux
- podman
- podman-bootc
- podman-desktop
- podman.man
- power-profiles-daemon
- power-profiles-daemon.devdoc
- prometheus-libvirt-exporter
- proton-vpn-cli
- proton-vpn-cli.dist
- protontricks
- protontricks.dist
- protonvpn-gui
- protonvpn-gui.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.nftables
- python313Packages.nftables.dist
- python313Packages.nmcli
- python313Packages.nmcli.dist
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-api-core.dist
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python313Packages.python-dbusmock
- python313Packages.python-dbusmock.dist
- python313Packages.pywlroots
- python313Packages.pywlroots.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python314Packages.ansible-builder
- python314Packages.ansible-builder.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.nftables
- python314Packages.nftables.dist
- python314Packages.nmcli
- python314Packages.nmcli.dist
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-api-core.dist
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- python314Packages.python-dbusmock
- python314Packages.python-dbusmock.dist
- python314Packages.pywlroots
- python314Packages.pywlroots.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile.dist
- ramalama
- ramalama.dist
- rimsort
- river-classic
- river-classic.man
- rivercarro
- rmenu
- rofi-network-manager
- rofi-vpn
- rubyPackages.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- scenefx
- sh4d0wup
- solaar
- solaar.dist
- steam
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- streamcontroller
- strongswanNM
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- swayfx-unwrapped.debug
- tests.devShellTools.nixos
- themechanger
- thermald
- thermald.devdoc
- tinywl
- tokyonight-gtk-theme
- totem
- ubports-click
- umu-launcher
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- utterly-nord-plasma
- vagrant
- vimix-gtk-themes
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virter
- virtnbdbackup
- virtnbdbackup.dist
- wayback-x11
- waybar
- waybox
- waydroid
- waydroid-nftables
- wayfire
- wayfire-with-plugins
- wayfire.man
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.wf-shell.man
- waywall
- wemeet
- weston
- wifi-qr
- wifi-qr.man
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_17
- wlroots_0_17.examples
- wlroots_0_18
- wlroots_0_18.examples
- wlroots_0_19
- wlroots_0_19.examples
- wrkflw
- x11docker
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.debug
- xdg-desktop-portal.installedTests
- xfce4-power-manager
- xfce4-systemload-plugin
- xfce4-weather-plugin
- xivlauncher
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp:70:59: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   70 |     g_pCompositor-&gt;scheduleFrameForMonitor(g_pCompositor-&gt;m_lastMonitor.lock());
      |                                                           ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:74:57: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   74 |     auto mon                           = g_pCompositor-&gt;m_lastMonitor.lock();
      |                                                         ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp:75:100: error: no match for &#x27;operator=&#x27; (operand types are &#x27;std::unordered_map&lt;int, FingerPos&gt;::mapped_type&#x27; {aka &#x27;FingerPos&#x27;} and &#x27;&lt;brace-enclosed initializer list&gt;&#x27;)
   75 |     this-&gt;finger_positions[ev.touchID] = {ev.pos * mon-&gt;m_pixelSize + mon-&gt;m_position, std::nullopt};
      |                                                                                                    ^
../src/TouchVisualizer.cpp:75:100: note: there are 2 candidates
In file included from ../src/TouchVisualizer.cpp:1:
../src/TouchVisualizer.hpp:5:8: note: candidate 1: &#x27;constexpr FingerPos&amp; FingerPos::operator=(const FingerPos&amp;)&#x27;
    5 | struct FingerPos {
      |        ^~~~~~~~~
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const FingerPos&amp;&#x27;
../src/TouchVisualizer.hpp:5:8: note: candidate 2: &#x27;constexpr FingerPos&amp; FingerPos::operator=(FingerPos&amp;&amp;)&#x27;
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;FingerPos&amp;&amp;&#x27;
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>  515 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:toggle&quot;, ::dispatchToggleOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/6qkvz4kz05sc7n6qy1mxvvv6ki48gdcn-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginSystem.hpp:6,
                 from src/main.cpp:1:
/nix/store/6qkvz4kz05sc7n6qy1mxvvv6ki48gdcn-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:516:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  516 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:open&quot;, ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/6qkvz4kz05sc7n6qy1mxvvv6ki48gdcn-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:517:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  517 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:close&quot;, ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/6qkvz4kz05sc7n6qy1mxvvv6ki48gdcn-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>

kdePackages.sierra-breeze-enhanced
<pre>  Target &quot;kcm_sierrabreezeenhanceddecoration&quot; links to:

    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

kdePackages.waylib
<pre>
    Qt6::QuickPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

lomiri.lomiri-ui-toolkit
<pre>  inversemousearea
  performance
  qquick_image_extension
  recreateview
  touchregistry
  tst_label13.qml
  tst_listitem_focus_bug.13.qml
  tst_scrollbar.13.qml
  tst_shortcuts.13.qml
  tst_tabbar.11.qml
  tst_tabs_with_repeater.11.qml
  tst_tabs_with_repeater.DEPRECATED_TOOLBAR.11.qml
  tst_textinput_touch.SEGFAULT.11.qml

Woot! Known problematic tests passed!
Consider removing these from ERROR_EXCEPTIONS/EXCEPTIONS in tests/checkresults.sh!
  tst_slotslayout.13.qml

make check in virtual frame buffer failed...
Tail of xvfb-run output:</pre>

python314Packages.qtile-extras
<pre>test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager9]
test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager10]
test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager11]
test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager12]
test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager13]
test/widget/test_wordclock.py::test_wordclock_language[1-x11-spanish]
test/widget/test_wordclock.py::test_wordclock_language[1-x11-swedish]
  /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=576) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layout/decorations/test_border_decorations.py: 7 warnings
test/widget/test_tooltip.py: 5 warnings
  /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=579) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_snapcast.py::test_snapcast_http_error[1-x11-error] - AssertionError: retry failed!
====== 1 failed, 348 passed, 1 skipped, 2 xfailed, 234 warnings in 51.33s ======
Default terminal has not been found.</pre>

qmenumodel
<pre>    Start 5: qmltest
5/9 Test #5: qmltest ..........................   Passed    1.68 sec
    Start 6: convertertest
6/9 Test #6: convertertest ....................   Passed    0.18 sec
    Start 7: modelsignalstest
7/9 Test #7: modelsignalstest .................   Passed    0.18 sec
    Start 8: treetest
8/9 Test #8: treetest .........................   Passed    0.18 sec
    Start 9: ayatanamenuactiontest
9/9 Test #9: ayatanamenuactiontest ............   Passed    0.19 sec

78% tests passed, 2 tests failed out of 9

Total Test time (real) =  25.18 sec

The following tests FAILED:
	  2 - menuchangestest (Failed)
	  3 - modeltest (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
