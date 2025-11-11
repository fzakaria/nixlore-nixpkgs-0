From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate: add man outputs to all packages that have man pages
Date: Tue, 11 Nov 2025 21:10:22 +0000
Message-ID: <459883.c3518737345@nixpkgs.nixlore.dev>
In-Reply-To: <459883@nixpkgs.nixlore.dev>
References: <459883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459883#issuecomment-3518737345
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459883`
Commit: [`b0507f7414fc8a9c2f6c977cf8e8986431336e86`](https://github.com/NixOS/nixpkgs/commit/b0507f7414fc8a9c2f6c977cf8e8986431336e86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0507f7414fc8a9c2f6c977cf8e8986431336e86..pull/459883/head))
Merge: [`87e027c25caf5ca281dcba9a02d2cfaab078fd30`](https://github.com/NixOS/nixpkgs/commit/87e027c25caf5ca281dcba9a02d2cfaab078fd30)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19277942598

---
### `x86_64-linux`

  :white_check_mark: 79 packages built:

- ayatana-indicator-display
- ayatana-indicator-session
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- hypnotix
- mate.atril
- mate.caja
- mate.caja-dropbox
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-netbook
- mate.mate-netbook.man
- mate.mate-notification-daemon
- mate.mate-notification-daemon.man
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-panel.man
- mate.mate-power-manager
- mate.mate-power-manager.man
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-settings-daemon.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-user-share
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.pluma
- mate.python-caja
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- pix
- plata-theme
- python312Packages.python-xapp
- python313Packages.python-xapp
- sticky
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xmonad_log_applet_mate
- xreader
- xviewer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ayatana-indicator-session

  :white_check_mark: 77 packages built:

- ayatana-indicator-display
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- hypnotix
- mate.atril
- mate.caja
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-netbook
- mate.mate-netbook.man
- mate.mate-notification-daemon
- mate.mate-notification-daemon.man
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-panel.man
- mate.mate-power-manager
- mate.mate-power-manager.man
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-settings-daemon.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-user-share
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.pluma
- mate.python-caja
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- pix
- plata-theme
- python312Packages.python-xapp
- python313Packages.python-xapp
- sticky
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xmonad_log_applet_mate
- xreader
- xviewer

---

Error logs: `aarch64-linux`

ayatana-indicator-session
<pre>** (process:1518): WARNING **: 20:50:13.666: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.login1: The connection is closed

** (process:1518): WARNING **: 20:50:13.666: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.Accounts: The connection is closed

** (process:1518): WARNING **: 20:50:13.666: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.DisplayManager: The connection is closed

** (process:1518): ERROR **: 20:50:19.089: /build/source/tests/gtest-dbus-fixture.h:104: timed out waiting for signal &#x27;&#x27;
cleaning up pid 1530

    Start 4: test-users
4/4 Test #4: test-users .......................   Passed    0.51 sec

75% tests passed, 1 tests failed out of 4

Total Test time (real) =  32.00 sec

The following tests FAILED:
	  3 - test-guest (SIGTRAP)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
