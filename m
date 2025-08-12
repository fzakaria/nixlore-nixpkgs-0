From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulse-visualizer: init at 1.2.2
Date: Tue, 12 Aug 2025 00:49:24 +0000
Message-ID: <432723.c3177328712@nixpkgs.nixlore.dev>
In-Reply-To: <432723@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723#issuecomment-3177328712
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432723`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16895878216

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pulse-visualizer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pulse-visualizer

---

Error logs: `aarch64-linux`

pulse-visualizer
<pre>
-- Build files have been written to: /build/source/build
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/15] Building CXX object CMakeFiles/pulse-visualizer.dir/src/audio_engine.cpp.o
FAILED: CMakeFiles/pulse-visualizer.dir/src/audio_engine.cpp.o
/nix/store/0r34311s7lka3iisjvhdaqpblqyk6g9f-gcc-wrapper-14.3.0/bin/g++ -DHAVE_PIPEWIRE=1 -DHAVE_PULSEAUDIO=1 -DPULSE_DATA_DIR=\"/nix/store/j3xd5s1wm1cq0l2cx7kwc1h10dsis6gd-pulse-visualizer-1.1.0/share/pulse-visualizer\" -I/nix/store/bffwb6cfhd6ax84hbiah6dhcacnr1bzj-pipewire-1.4.6-dev/include/pipewire-0.3 -I/nix/store/bffwb6cfhd6ax84hbiah6dhcacnr1bzj-pipewire-1.4.6-dev/include/spa-0.2 -isystem /nix/store/kpc6r6znc82lxyicc37zyg18gndpdf7j-freetype-2.13.3-dev/include/freetype2 -O3 -ffast-math -flto -DNDEBUG -std=gnu++20 -D_REENTRANT -Wno-nan-infinity-disabled -MD -MT CMakeFiles/pulse-visualizer.dir/src/audio_engine.cpp.o -MF CMakeFiles/pulse-visualizer.dir/src/audio_engine.cpp.o.d -o CMakeFiles/pulse-visualizer.dir/src/audio_engine.cpp.o -c /build/source/src/audio_engine.cpp
/build/source/src/audio_engine.cpp:310:10: fatal error: immintrin.h: No such file or directory
  310 | #include <immintrin.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
[2/15] Building CXX object CMakeFiles/pulse-visualizer.dir/src/config.cpp.o
[3/15] Building CXX object CMakeFiles/pulse-visualizer.dir/src/graphics.cpp.o
/build/source/src/graphics.cpp: In function 'std::pair<float, float> Graphics::Font::getTextSize(const char*, const float&, size_t)':
/build/source/src/graphics.cpp:298:90: note: parameter passing for argument of type 'std::pair<float, float>' when C++17 is enabled changed to match C++14 in GCC 10.1
  298 | std::pair<float, float> getTextSize(const char* text, const float& size, size_t sdlWindow) {
      |                                                                                          ^
[4/15] Building CXX object CMakeFiles/pulse-visualizer.dir/src/dsp.cpp.o
ninja: build stopped: subcommand failed.</pre>
