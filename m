From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-{settings-daemon,control-center,shell}: fix crash with hands-free profile
Date: Fri, 23 Jan 2026 20:28:31 +0000
Message-ID: <482791.c3792261263@nixpkgs.nixlore.dev>
In-Reply-To: <482791@nixpkgs.nixlore.dev>
References: <482791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482791#issuecomment-3792261263
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482791`
Commit: [`f6375b5135bc913580bb50c2c0736fd808aea24a`](https://github.com/NixOS/nixpkgs/commit/f6375b5135bc913580bb50c2c0736fd808aea24a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6375b5135bc913580bb50c2c0736fd808aea24a..pull/482791/head))
Merge: [`e5183b9dc89e33607f09e7c5abb103c9f1a62d55`](https://github.com/NixOS/nixpkgs/commit/e5183b9dc89e33607f09e7c5abb103c9f1a62d55)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21299393090

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ayatana-indicator-session

  :white_check_mark: 82 packages built:

- adapta-gtk-theme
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
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk

---

Error logs: `x86_64-linux`

ayatana-indicator-session
<pre>** (process:2444): WARNING **: 20:04:59.770: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.DisplayManager: The connection is closed

** (process:2444): CRITICAL **: 20:05:00.073: my_switch_to_username: assertion &#x27;p-&gt;dm_seat != NULL&#x27; failed

** (process:2444): ERROR **: 20:05:04.983: /build/source/tests/gtest-dbus-fixture.h:104: timed out waiting for signal &#x27;`\u001fI&#x27;
cleaning up pid 2481

    Start 3: test-guest
3/4 Test #3: test-guest .......................   Passed    0.96 sec
    Start 4: test-users
4/4 Test #4: test-users .......................   Passed    1.33 sec

75% tests passed, 1 tests failed out of 4

Total Test time (real) =  34.22 sec

The following tests FAILED:
	  2 - test-actions (SIGTRAP)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :white_check_mark: 83 packages built:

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
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
