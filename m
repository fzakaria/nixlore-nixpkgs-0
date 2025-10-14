From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:18:05 +0000
Message-ID: <450821.c3403250978@nixpkgs.nixlore.dev>
In-Reply-To: <450821@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#issuecomment-3403250978
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450821`
Commit: `966f3988e607730b03fd7f95fd0a2de30f3895d8`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 19 packages failed to build:

- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.lomiri
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-music-app
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc

  :white_check_mark: 63 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- libqtdbusmock
- libqtdbustest
- libsForQt5.quickflux (plasma5Packages.quickflux)
- libsForQt5.quickflux.dev (plasma5Packages.quickflux.dev)
- lomiri.geonames
- lomiri.geonames.bin
- lomiri.geonames.dev
- lomiri.geonames.devdoc
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-settings-components
- lomiri.lomiri-telephony-service
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- net-cpp
- net-cpp.dev
- net-cpp.doc
- process-cpp
- process-cpp.dev
- properties-cpp
- ubports-click

---

Error logs: `x86_64-linux`

dbus-cpp
<pre>10/15 Test #10: message_test .....................   Passed    0.02 sec
      Start 11: match_rule_test
11/15 Test #11: match_rule_test ..................   Passed    0.01 sec
      Start 12: message_router_test
12/15 Test #12: message_router_test ..............   Passed    0.02 sec
      Start 13: service_test
13/15 Test #13: service_test .....................   Passed    0.24 sec
      Start 14: service_watcher_test
14/15 Test #14: service_watcher_test .............   Passed    0.11 sec
      Start 15: signal_delivery_test
15/15 Test #15: signal_delivery_test .............   Passed    0.24 sec

93% tests passed, 1 tests failed out of 15

Total Test time (real) = 609.91 sec

The following tests FAILED:
	  1 - async_execution_load_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
