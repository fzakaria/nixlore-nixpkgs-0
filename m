From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for GNOME components
Date: Fri, 09 Oct 2026 13:26:02 +0000
Message-ID: <569808.c6081822467@nixpkgs.nixlore.dev>
In-Reply-To: <569808@nixpkgs.nixlore.dev>
References: <569808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569808#issuecomment-6081822467
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages seem to build but it's not trivial to verify that only `systemdLibs` things are used at runtime. I might get back to this at a later point in time.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569808 --additional-package nixosTests.gnome`
Commit: `b3be5911c1275ad055a74ab708075c4c86b7b27d`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- hqplayerd
- xmonad-log-applet

  ✅ 1 test built:

- nixosTests.gnome

  ✅ 127 packages built:

- beyond-identity
- budgie-desktop-with-plugins
- adapta-gtk-theme
- almanah
- cheese
- code-nautilus
- budgie-gsettings-overrides
- budgie-desktop
- budgie-session
- collision
- gcr_3
- budgie-analogue-clock-applet
- gdm
- eiciel
- budgie-systemmonitor-applet
- file-roller
- budgie-user-indicator-redux
- dropbox-cli
- cinnamon-gsettings-overrides
- gnome-desktop-testing
- gnome-disk-utility
- gnome-builder
- gnome-firmware
- gnome-initial-setup
- gnome-keyring
- gnome-logs
- bitwarden-desktop
- gnome-packagekit
- geary
- gnome-music
- gnome-remote-desktop
- gnome-session
- gnome-session-ctl
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-system-monitor
- gnome-terminal
- cinnamon
- gnome-tweaks
- gnome-panel-with-modules
- budgie-control-center
- gnomeExtensions.easyScreenCast
- github-desktop
- gnome.nixos-gsettings-overrides
- grilo-plugins
- insync-nautilus
- libcryptui
- gnome-applets
- localsearch
- gnome-control-center
- gnome-flashback
- gnomeExtensions.desktop-icons-ng-ding
- mutter
- cinnamon-screensaver
- mutter48 (pantheon.mutter)
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-seahorse
- marble-shell-theme
- gnomeExtensions.gsconnect
- nemo-with-extensions
- pan
- gnome-boxes
- nautilus
- gnome-browser-connector
- pantheon-tweaks
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnome-panel
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.elementary-onboarding
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-bluetooth
- pantheon.elementary-monitor
- pantheon.switchboard-plug-pantheon-shell
- networkmanager-openconnect
- pantheon.switchboard-plug-power
- pantheon.elementary-session-settings
- pantheon.wingpanel
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.switchboard-plug-security-privacy
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-notifications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-indicator-sound
- pantheon.elementary-settings-daemon
- papers
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- pinentry-gnome3
- rygel
- seahorse
- shotwell
- pantheon.wingpanel-applications-menu
- phoc
- ayatana-indicator-session
- lomiri.lomiri-session
- surf
- sysprof
- surf-display
- themechanger
- tokyonight-gtk-theme
- wingpanel-indicator-namarupa
- vscode-extensions.prince781.vala
- xdg-desktop-portal-gtk
- phosh
- pantheon.elementary-greeter
- vala-language-server
- phosh-mobile-settings
- pinentry-all
- totem
- lomiri.lomiri-history-service
- streamcontroller
- lomiri.lomiri-telephony-service
- lomiri.lomiri

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- xmonad-log-applet

  ✅ 1 test built:

- nixosTests.gnome

  ✅ 124 packages built:

- adapta-gtk-theme
- gnome-control-center
- gnome-desktop-testing
- gnome-disk-utility
- gnome-firmware
- gnome-flashback
- gnome-initial-setup
- gnome-keyring
- gnome-logs
- gnome-music
- gnome-packagekit
- gnome-panel
- gnome-panel-with-modules
- gnome-remote-desktop
- gnome-session
- gnome-session-ctl
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-system-monitor
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- libcryptui
- localsearch
- lomiri.lomiri
- lomiri.lomiri-history-service
- lomiri.lomiri-session
- lomiri.lomiri-telephony-service
- marble-shell-theme
- mutter
- mutter48 (pantheon.mutter)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-seahorse
- nemo-with-extensions
- networkmanager-openconnect
- gcr_3
- gdm
- collision
- budgie-systemmonitor-applet
- pan
- pantheon.elementary-gsettings-schemas
- budgie-desktop
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- code-nautilus
- pantheon.file-roller-contract
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- cheese
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- cinnamon-gsettings-overrides
- pantheon.gala
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-with-indicators
- papers
- phoc
- pantheon.switchboard-plug-pantheon-shell
- pinentry-gnome3
- rygel
- seahorse
- shotwell
- eiciel
- pantheon.elementary-session-settings
- pantheon.elementary-greeter
- sysprof
- surf-display
- tokyonight-gtk-theme
- phosh
- surf
- vala-language-server
- totem
- xdg-desktop-portal-gtk
- pinentry-all
- vscode-extensions.prince781.vala
- bitwarden-desktop
- phosh-mobile-settings
- github-desktop
- file-roller
- budgie-control-center
- wingpanel-indicator-namarupa
- almanah
- budgie-user-indicator-redux
- themechanger
- pantheon-tweaks
- streamcontroller
- cinnamon-screensaver
- pantheon.elementary-monitor
- budgie-analogue-clock-applet
- ayatana-indicator-session
- gnome-browser-connector
- geary
- gnome-builder
- budgie-session
- gnome-applets
- budgie-gsettings-overrides
- budgie-desktop-with-plugins
- cinnamon
- gnome-boxes
