From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lomiri,lomiri-qt6}.lomiri-api: 0.3.1 -> 0.3.2
Date: Sun, 17 May 2026 15:58:28 +0000
Message-ID: <511369.c4471294256@nixpkgs.nixlore.dev>
In-Reply-To: <511369@nixpkgs.nixlore.dev>
References: <511369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511369#issuecomment-4471294256
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511369`
Commit: `e6b8091c45c191263828400eefa19e9af46d39c1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lomiri-qt6.lomiri-thumbnailer
- lomiri-qt6.lomiri-thumbnailer.dev
- lomiri-qt6.lomiri-thumbnailer.doc

  :white_check_mark: 68 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri-qt6.gmenuharness
- lomiri-qt6.lomiri-api
- lomiri-qt6.lomiri-api.dev
- lomiri-qt6.lomiri-api.doc
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-app-launch.dev
- lomiri-qt6.lomiri-app-launch.doc
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-content-hub.dev
- lomiri-qt6.lomiri-content-hub.examples
- lomiri-qt6.lomiri-download-manager
- lomiri-qt6.lomiri-download-manager.dev
- lomiri-qt6.lomiri-indicator-network
- lomiri-qt6.lomiri-indicator-network.dev
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.lomiri-url-dispatcher.dev
- lomiri-qt6.lomiri-url-dispatcher.lib
- lomiri-qt6.morph-browser
- lomiri.gmenuharness
- lomiri.lomiri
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
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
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

---

Error logs: `x86_64-linux`

lomiri-qt6.lomiri-thumbnailer
<pre>      Start 22: stand-alone-lomiri-thumbnailer-qt-headers
21/25 Test #22: stand-alone-lomiri-thumbnailer-qt-headers ....   Passed    1.87 sec
      Start 23: clean-public-lomiri-thumbnailer-qt-headers
22/25 Test #23: clean-public-lomiri-thumbnailer-qt-headers ...   Passed    0.04 sec
      Start 24: copyright
23/25 Test #24: copyright ....................................   Passed    0.00 sec
      Start 25: whitespace
24/25 Test #25: whitespace ...................................   Passed    0.07 sec
      Start 26: qt_example
25/25 Test #26: qt_example ...................................   Passed    1.41 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 243.36 sec

The following tests FAILED:
	  3 - dbus (Failed)
	 10 - lomiri-thumbnailer-qt6 (Failed)
	 15 - thumbnailer-admin (Failed)
Errors while running CTest</pre>

---

`lomiri-qt6.lomiri-thumbnailer` build failure is pre-existing: #520537. Aside from that, all `.passthru.tests` in all successfully rebuilt packages pass.
