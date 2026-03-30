From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] gnome-{settings-daemon,control-center,shell}: fix crash with hands-free profile
Date: Mon, 30 Mar 2026 13:33:16 +0000
Message-ID: <504989.c4155084559@nixpkgs.nixlore.dev>
In-Reply-To: <504989@nixpkgs.nixlore.dev>
References: <504989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504989#issuecomment-4155084559
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504989`
Commit: [`fcc9e142f45cb0280dc94c927d8bd898e534e762`](https://github.com/NixOS/nixpkgs/commit/fcc9e142f45cb0280dc94c927d8bd898e534e762) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcc9e142f45cb0280dc94c927d8bd898e534e762..pull/504989/head))
Merge: [`e50500bee3e0351673117fb3bb5a886435e0ffbe`](https://github.com/NixOS/nixpkgs/commit/e50500bee3e0351673117fb3bb5a886435e0ffbe)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23746176758

---
### `x86_64-linux`

  :white_check_mark: 84 packages built:

- adapta-gtk-theme
- ayatana-indicator-session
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
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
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
- streamcontroller
- themechanger
- tokyonight-gtk-theme
- vimix-gtk-themes
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk

---
### `aarch64-linux`

  :white_check_mark: 84 packages built:

- adapta-gtk-theme
- ayatana-indicator-session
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
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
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
- streamcontroller
- themechanger
- tokyonight-gtk-theme
- vimix-gtk-themes
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
