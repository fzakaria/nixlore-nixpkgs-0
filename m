From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lomiri,lomiri-qt6}.lomiri-api: 0.3.2 -> 0.4.0
Date: Tue, 06 Oct 2026 22:35:01 +0000
Message-ID: <565308.c6026695041@nixpkgs.nixlore.dev>
In-Reply-To: <565308@nixpkgs.nixlore.dev>
References: <565308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565308#issuecomment-6026695041
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565308`
Commit: `0eb3ac5ce24808a70ba0e8923c717cd121933896`

---
### `x86_64-linux`

  :white_check_mark: 44 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri-qt6.gmenuharness
- lomiri-qt6.lomiri-api
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-download-manager
- lomiri-qt6.lomiri-indicator-network
- lomiri-qt6.lomiri-notifications
- lomiri-qt6.lomiri-push-qml
- lomiri-qt6.lomiri-thumbnailer
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.gmenuharness
- lomiri.lomiri
- lomiri.lomiri-api
- lomiri.lomiri-app-launch
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports

---

(results from custom passthru.tests runner below)

  100 passthru.tests entries built (43 unique):

- ayatana-indicator-bluetooth.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-datetime.passthru.tests.startup (vm-test-run-ayatana-indicators)
- ayatana-indicator-display.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-power.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-session.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-sound.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- startup (vm-test-run-ayatana-indicators)

- libayatana-common.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-libayatana-common-0.9.13)
- lomiri-qt6.gmenuharness.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-gmenuharness-0.1.6)
- lomiri-qt6.lomiri-api.passthru.tests

- package-tests (lomiri-api-0.4.0)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-api-0.4.0)

- lomiri-qt6.lomiri-app-launch.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-app-launch-0.2.0)
- lomiri-qt6.lomiri-content-hub.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-content-hub-2.2.3)
- lomiri-qt6.lomiri-download-manager.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-download-manager-0.3.3)
- lomiri-qt6.lomiri-indicator-network.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-indicator-network-1.2.0)
- lomiri-qt6.lomiri-notifications.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-notifications-1.4.0)
- lomiri-qt6.lomiri-thumbnailer.passthru.tests.pkg-config (check-pkg-config-lomiri-thumbnailer)
- lomiri-qt6.lomiri-url-dispatcher.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-url-dispatcher-0.1.5)
- lomiri-qt6.morph-browser.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- standalone (vm-test-run-morph-browser-qt6-standalone)

- lomiri.gmenuharness.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-gmenuharness-0.1.6)
- lomiri.lomiri.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.lomiri-api.passthru.tests

- package-tests (lomiri-api-0.4.0)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-api-0.4.0)

- lomiri.lomiri-app-launch.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-app-launch-0.2.0)
- lomiri.lomiri-calendar-app.passthru.tests.vm (vm-test-run-lomiri-calendar-app-standalone)
- lomiri.lomiri-camera-app.passthru.tests

- basic (vm-test-run-lomiri-camera-app-basic)
- v4l2-photo (vm-test-run-lomiri-camera-app-v4l2-photo)
- v4l2-qr (vm-test-run-lomiri-camera-app-v4l2-qr)

- lomiri.lomiri-clock-app.passthru.tests.vm (vm-test-run-lomiri-clock-app-standalone)
- lomiri.lomiri-content-hub.passthru.tests

- pkg-config (check-meta-pkg-config-modules-for-lomiri-content-hub-2.2.3)
- vm (vm-test-run-lomiri-desktop-appinteractions)

- lomiri.lomiri-docviewer-app.passthru.tests.vm (vm-test-run-lomiri-docviewer-app-standalone)
- lomiri.lomiri-download-manager.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-download-manager-0.3.3)
- lomiri.lomiri-filemanager-app.passthru.tests.vm (vm-test-run-lomiri-filemanager-app-standalone)
- lomiri.lomiri-gallery-app.passthru.tests

- basic (vm-test-run-lomiri-gallery-app-standalone-basic)
- format-bmp (vm-test-run-lomiri-gallery-app-standalone-format-BMP)
- format-gif (vm-test-run-lomiri-gallery-app-standalone-format-GIF)
- format-jpg (vm-test-run-lomiri-gallery-app-standalone-format-JPG)
- format-mp4 (vm-test-run-lomiri-gallery-app-standalone-format-MP4)
- format-png (vm-test-run-lomiri-gallery-app-standalone-format-PNG)

- lomiri.lomiri-indicator-datetime.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- startup (vm-test-run-ayatana-indicators)

- lomiri.lomiri-indicator-network.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-indicator-network-1.2.0)
- startup (vm-test-run-ayatana-indicators)

- lomiri.lomiri-mediaplayer-app.passthru.tests.vm (vm-test-run-lomiri-mediaplayer-app-standalone)
- lomiri.lomiri-music-app.passthru.tests.vm (vm-test-run-lomiri-music-app-standalone)
- lomiri.lomiri-notifications.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-notifications-1.4.0)
- lomiri.lomiri-session.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.lomiri-system-settings.passthru.tests

- pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.4.0)
- standalone (vm-test-run-lomiri-system-settings-standalone)

- lomiri.lomiri-system-settings-unwrapped.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.4.0)
- lomiri.lomiri-telephony-service.passthru.tests.vm (vm-test-run-ayatana-indicators)
- lomiri.lomiri-thumbnailer.passthru.tests

- format-bmp (vm-test-run-lomiri-gallery-app-standalone-format-BMP)
- format-gif (vm-test-run-lomiri-gallery-app-standalone-format-GIF)
- format-jpg (vm-test-run-lomiri-gallery-app-standalone-format-JPG)
- format-mp4 (vm-test-run-lomiri-gallery-app-standalone-format-MP4)
- format-png (vm-test-run-lomiri-gallery-app-standalone-format-PNG)
- music-app (vm-test-run-lomiri-music-app-standalone)
- pkg-config (check-pkg-config-lomiri-thumbnailer)

- lomiri.lomiri-url-dispatcher.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-url-dispatcher-0.1.5)
- lomiri.qtmir.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)
- pkg-config (check-meta-pkg-config-modules-for-qtmir-debian-upstream-0.8.0-unstable-2026-03-11)

- lomiri.teleports.passthru.tests.vm (vm-test-run-teleports-standalone)
