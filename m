From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-settings-daemon: cleanup dependencies
Date: Sun, 09 Aug 2026 12:34:38 +0000
Message-ID: <549502.c5231546958@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502#issuecomment-5231546958
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ayatana-indicator-session is flaky, succeeded on the second try.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549502`
Commit: `444c58264011624ed5bc6f43f6c92227f882d7c1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ayatana-indicator-session

  :white_check_mark: 55 packages built:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-session
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- gnome-browser-connector
- gnome-control-center
- gnome-disk-utility
- gnome-session
- gnome-settings-daemon
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- marble-shell-theme
- mutter
- mutter48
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
- tests.config-nix-unit
- themechanger
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk

---

ayatana-indicator-session
<pre>** (process:2605): WARNING **: 12:32:09.451: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.login1: The connection is closed

** (process:2605): WARNING **: 12:32:09.451: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.Accounts: The connection is closed

** (process:2605): WARNING **: 12:32:09.451: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.DisplayManager: The connection is closed

** (process:2605): ERROR **: 12:32:14.754: /build/source/tests/gtest-dbus-fixture.h:104: timed out waiting for signal &#x27;\u0010:H&#x27;
cleaning up pid 2620

    Start 4: test-users
4/4 Test #4: test-users .......................   Passed    0.25 sec

75% tests passed, 1 tests failed out of 4

Total Test time (real) =  31.24 sec

The following tests FAILED:
	  3 - test-guest (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
