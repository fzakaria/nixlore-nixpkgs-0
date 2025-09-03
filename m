From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.cmake-extras: 1.8 -> 1.9
Date: Wed, 03 Sep 2025 15:53:12 +0000
Message-ID: <439387.r3181297557@nixpkgs.nixlore.dev>
In-Reply-To: <439387@nixpkgs.nixlore.dev>
References: <439387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439387#pullrequestreview-3181297557
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439387`
Commit: `cec7de03731975424a767393ce59d1cc6c73d301`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- net-cpp
- net-cpp.dev
- net-cpp.doc

  :white_check_mark: 89 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- libayatana-common
- libqtdbusmock
- libqtdbustest
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.cmake-extras
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- lomiri.gmenuharness
- lomiri.hfd-service
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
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
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-schemas
- lomiri.lomiri-session
- lomiri.lomiri-settings-components
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-ui-extras
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc
- persistent-cache-cpp
- persistent-cache-cpp.dev
- persistent-cache-cpp.doc
- process-cpp
- process-cpp.dev
- properties-cpp
- qmenumodel
- qmenumodel.dev
- ubports-click

---

Error logs: `x86_64-linux`

net-cpp
<pre>  493 |           typename StdFunction = decltype(std::function(std::declval<Func>()))>
      |                                                        ^
In file included from /nix/store/frdjnx6d3af4m38jw3xy60yc9yl6i4j5-gtest-1.17.0-dev/include/gtest/gtest.h:67,
                 from /nix/store/frdjnx6d3af4m38jw3xy60yc9yl6i4j5-gtest-1.17.0-dev/include/gmock/internal/gmock-internal-utils.h:51:
/nix/store/frdjnx6d3af4m38jw3xy60yc9yl6i4j5-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
  483 |           typename StdFunction = decltype(std::function(std::declval<Func>()))>
      |                                                        ^
/nix/store/frdjnx6d3af4m38jw3xy60yc9yl6i4j5-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
  493 |           typename StdFunction = decltype(std::function(std::declval<Func>()))>
      |                                                        ^
make[2]: *** [tests/CMakeFiles/header_test.dir/build.make:79: tests/CMakeFiles/header_test.dir/header_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1195: tests/CMakeFiles/header_test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [tests/CMakeFiles/http_client_load_test.dir/build.make:79: tests/CMakeFiles/http_client_load_test.dir/http_client_load_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1291: tests/CMakeFiles/http_client_load_test.dir/all] Error 2
make[2]: *** [tests/CMakeFiles/http_client_test.dir/build.make:79: tests/CMakeFiles/http_client_test.dir/http_client_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1227: tests/CMakeFiles/http_client_test.dir/all] Error 2
make[2]: *** [tests/CMakeFiles/http_streaming_client_test.dir/build.make:79: tests/CMakeFiles/http_streaming_client_test.dir/http_streaming_client_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1259: tests/CMakeFiles/http_streaming_client_test.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---

`net-cpp` failure is pre-existing. It's not actually used anywhere, so it's not critical for the DE. I'll look into it.

Build failures by r-ryantm are likely due to test flakiness in some derivations, everything built fine on my end.

Didn't run the VM tests for every impacted package, since this bump's only real change is a raised minimum CMake version. But some are getting stuck, i.e. clock app… Prolly OCR issues again :roll_eyes:.

tl;dr, this PR should be fine as-is.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
