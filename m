From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix build failures across Lomiri ecosystem
Date: Fri, 18 Jul 2025 23:56:17 +0000
Message-ID: <426506.c3091276607@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506#issuecomment-3091276607
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426506`
Commit: `17016c0ca0d7d82636d200b0e967f08f61a5f76c`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- net-cpp
- net-cpp.dev
- net-cpp.doc

  :white_check_mark: 73 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- libayatana-common
- librda
- librda.bin
- librda.dev
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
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
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-polkit-agent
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
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc
- mir_2_15
- mir_2_15.dev
- persistent-cache-cpp
- persistent-cache-cpp.dev
- persistent-cache-cpp.doc
- process-cpp
- process-cpp.dev
- properties-cpp
- ubports-click

---

Error logs: `x86_64-linux`

net-cpp
<pre>/build/source/include/core/net/http/streaming_request.h:47:22: note:   by 'virtual core::net::http::Response core::net::http::StreamingRequest::execute(const core::net::http::Request::ProgressHandler&, const DataHandler&)'
   47 |     virtual Response execute(const ProgressHandler& ph, const DataHandler& dh) = 0;
      |                      ^~~~~~~
make[2]: *** [tests/CMakeFiles/header_test.dir/build.make:79: tests/CMakeFiles/header_test.dir/header_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1195: tests/CMakeFiles/header_test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67,
                 from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gmock/internal/gmock-internal-utils.h:51:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[2]: *** [tests/CMakeFiles/http_client_load_test.dir/build.make:79: tests/CMakeFiles/http_client_load_test.dir/http_client_load_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1291: tests/CMakeFiles/http_client_load_test.dir/all] Error 2
make[2]: *** [tests/CMakeFiles/http_client_test.dir/build.make:79: tests/CMakeFiles/http_client_test.dir/http_client_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1227: tests/CMakeFiles/http_client_test.dir/all] Error 2
make[2]: *** [tests/CMakeFiles/http_streaming_client_test.dir/build.make:79: tests/CMakeFiles/http_streaming_client_test.dir/http_streaming_client_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1259: tests/CMakeFiles/http_streaming_client_test.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
