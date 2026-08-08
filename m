From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnome: 50.3 -> 50.4
Date: Sat, 08 Aug 2026 19:35:12 +0000
Message-ID: <550562.c5227765521@nixpkgs.nixlore.dev>
In-Reply-To: <550562@nixpkgs.nixlore.dev>
References: <550562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550562#issuecomment-5227765521
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jogger is a pre-existing failure, see https://hydra.nixos.org/build/340265866.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550562 --additional-package nixosTests.gnome --additional-package nixosTests.gnome-extensions`
Commit: `c2a0a3ea9bde3da2ae72ff6a30c2edb69cf50ecf`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- xmonad_log_applet

  :x: 1 package failed to build:

- jogger

  :white_check_mark: 2 tests built:

- nixosTests.gnome
- nixosTests.gnome-extensions

  :white_check_mark: 167 packages built:

- almanah
- annotator
- ashpd-demo
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- calls
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- code-nautilus
- collision
- dropbox-cli
- eiciel
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- file-roller
- folks
- fotema
- fractal
- gdm
- geary
- gexiv2_0_16
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-flashback
- gnome-initial-setup
- gnome-maps
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-panel
- gnome-panel-with-modules
- gnome-photos
- gnome-session
- gnome-shell
- gnome-terminal
- gnome-tweaks
- gnome-user-docs
- gnome.gvfs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- gvfs
- insync-nautilus
- konbucase
- libmsgraph
- libshumate
- lifeograph
- localsearch
- marble-shell-theme
- minder
- mutter
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- ns-usbloader
- pantheon-tweaks
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-dock
- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-iconbrowser
- pantheon.elementary-mail
- pantheon.elementary-maps
- pantheon.elementary-monitor
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.epiphany
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.granite7
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- pantheon.switchboard-plug-wacom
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
- pantheon.xdg-desktop-portal-pantheon
- papers
- phoc
- phosh
- phosh-mobile-settings
- planify
- plasticity
- rapidraw
- shortwave
- shotwell
- stamp
- swaynotificationcenter
- swaysettings
- taxi
- tests.config-nix-unit
- themechanger
- totem
- valent
- wingpanel-indicator-namarupa

---

jogger
<pre>     |  ^^^^^^^^
hint: Use [class@AlertDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcements.blp line 4 column 32:
   4 |template $VoiceAnnouncements : Adw.PreferencesWindow {
     |                               ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcement_triggers.blp line 16 column 39:
  16 |template $VoiceAnnouncementTriggers : Adw.PreferencesWindow {
     |                                      ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

[17/18] Generating data/jogger_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
FAILED: [code=101] src/jogger
/nix/store/di26b1kkbammy0sj70nq5qzvfrh78wxl-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/k72ws5y5hqp187dasmnfikm0hz5xy432-cargo-1.97.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/jogger src/jogger
ninja: build stopped: subcommand failed.</pre>
