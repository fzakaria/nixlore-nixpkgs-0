From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 8.4.0 -> 9.0.0
Date: Tue, 20 Oct 2026 14:51:50 +0000
Message-ID: <576426.c6293744291@nixpkgs.nixlore.dev>
In-Reply-To: <576426@nixpkgs.nixlore.dev>
References: <576426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576426#issuecomment-6293744291
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576426`
Commit: `6cc4b58447ead47826a235111141b04ee84d2f2b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 24 packages built:

- caelestia-shell
- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 24 packages built:

- caelestia-shell
- contour
- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>[2/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/rmi23ljjd4ch8a30jyx43yrc8xdmrbyf-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/yfg4l121j2mca811yray6njvh0xgrsxc-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[3/15] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Actions.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/rmi23ljjd4ch8a30jyx43yrc8xdmrbyf-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/yfg4l121j2mca811yray6njvh0xgrsxc-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Actions.cpp.o -MF src/gestures/libgestures.a.p/Actions.cpp.o.d -o src/gestures/libgestures.a.p/Actions.cpp.o -c ../src/gestures/Actions.cpp
In file included from ../src/gestures/Actions.cpp:1:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
../src/gestures/Actions.cpp: In member function &#x27;virtual wf::touch::action_status_t LongPress::update_state(const wf::touch::gesture_state_t&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
ninja: build stopped: subcommand failed.
[nixbuild.net] Build 13761599 finished in 9 seconds with status &#x27;build_failed&#x27;. Max memory usage was 1.1 of 7.0 GB. Average CPU utilization was 53% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761599?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgoPuL4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEL_4xwYSJAgAEiBA2Lvk6H7nKa09k-U3joX4-phaC9O3HJaFPGDsvYXZXBpAthclnPaCzSuyFcf744gFMDkQu9tlXtbfyv20KwP2_M3wLL5E51dvxHtwpJijO1_TGua6spQpmABQNWR9mWHQDiIiCiDDugmF59plLx9HByBHLtfV-J2rZ5kOktP1-AcqPfDFaw==</pre>

hyprlandPlugins.hyprspace
<pre>   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:12:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1
[nixbuild.net] Build 13761604 finished in 7 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.7 of 7.0 GB. Average CPU utilization was 43% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761604?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgwPuL4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMT4xwYSJAgAEiB8N4Vi_ntRcp4WZnxRbiCUhtKDDKXTIe45IAbi4a6C4BpAqWxDf-V7T6fIDKB5SCCBebvSmTb_jRpMZofGYqNDwGyuWLCs1fDb1myV-AurtoCsTUsEqpboz6nczl2wLV_UASIiCiBgT_LmdWO2fB9tZZBcKU5NSfbgMrqX-WuVu6VITNMpRA==</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/b32102rcdcf4y2jxpnhhkbay4ypq4czz-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/nyjr5b3ib747yls4n9jq5ijr6wqg6wdc-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it
[nixbuild.net] Build 13761606 finished in 7 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.7 of 7.0 GB. Average CPU utilization was 41% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761606?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgyPuL4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMb4xwYSJAgAEiBHPk0pOVevZLuuprbMWjDiE1dDK-bWDuO0flTFsbSxdBpAEvbSdrEYnz0sw6duXpQUI_oRErOoroQGQfJ68MCKoW9zu9tAIT30Yf2nRW06l9zIeBnNjg705sQFWs4nMpi6ASIiCiA8C8qWmLSeWWgfD4P2cC9ZrX6-Byk1tkLHQ42nZJrz4w==</pre>

---

Error logs: `aarch64-linux`

hyprlandPlugins.hyprgrass
<pre>      |          ^~~~~~~~~~~~~~~~~
../src/gestures/Actions.cpp: In member function &#x27;virtual wf::touch::action_status_t LongPress::update_state(const wf::touch::gesture_state_t&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/Actions.cpp:80:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   80 |     switch (event.type) {
      |            ^
[5/15] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
FAILED: [code=1] src/gestures/libgestures.a.p/Gestures.cpp.o
g++ -Isrc/gestures/libgestures.a.p -Isrc/gestures -I../src/gestures -I/nix/store/z925clpdiaqqy3k9m7f6jdmg74ji3gjb-wf-touch-0-unstable-2026-07-18-dev/include -I/nix/store/apkzs65mf9xrpa0nzzfi2852qbp1pyjp-glm-1.0.3/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -Wimplicit-fallthrough -Wall -fPIC -MD -MQ src/gestures/libgestures.a.p/Gestures.cpp.o -MF src/gestures/libgestures.a.p/Gestures.cpp.o.d -o src/gestures/libgestures.a.p/Gestures.cpp.o -c ../src/gestures/Gestures.cpp
In file included from ../src/gestures/Gestures.cpp:2:
../src/gestures/Actions.hpp:143:10: error: &#x27;bool PinchAction::exceeds_tolerance(const wf::touch::gesture_state_t&amp;)&#x27; marked &#x27;override&#x27;, but does not override
  143 |     bool exceeds_tolerance(const wf::touch::gesture_state_t&amp; state) override;
      |          ^~~~~~~~~~~~~~~~~
[6/15] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[7/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.
[nixbuild.net] Build 13761726 finished in 29 seconds with status &#x27;build_failed&#x27;. Max memory usage was 1.2 of 4.6 GB. Average CPU utilization was 31% of 4 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761726?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg-_6L4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEL75xwYSJAgAEiD8ww8SEt1a7U5xKlyfQ2OZCZ39m5kYUm0D7tMTsPfBRRpAJFPFquT9OAsUvY8UdJgOyB2w5uioaWgfr_NytjYUDga1EBS5AAMFA3bJDzpzbfwBr9VqNi7kjF5STek_LLolCSIiCiDvPM3AJG2t3M8b9qTGWHyKUX-3YeG943HH4Qji2pL0DQ==</pre>

hyprlandPlugins.hyprspace
<pre>   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:12:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1
[nixbuild.net] Build 13761733 finished in 8 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.5 of 4.2 GB. Average CPU utilization was 42% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761733?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg-f6L4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMX5xwYSJAgAEiB7LirhROKE0kEGmWMeg3SEiJBPxHnQz3tswIcej80_bBpA0WI2ToxD3YM23bwXWNgV0TzfFP3kSnDXJHUnXvUtKR7ZJU78HHVw1bgSGvvfNK8McO2wPHiVH4fOjw7xLM1ZACIiCiANqYhmkvaXY4DgtA8EoSjMT8cP-NEA3tbCNDGSd-QkRA==</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/zmi49i9l0fd1zll6qxr30z62czlyp6bw-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/6iwk9hppg8q0fr54mg28klc1hgaizhaa-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it
[nixbuild.net] Build 13761734 finished in 9 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.6 of 4.2 GB. Average CPU utilization was 32% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/13761734?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg_v6L4wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMb5xwYSJAgAEiAXKXmvwcFsVYPEFxYDTX-_qtU0nMYjSwzN623csU5OlRpAPb0TEFexlHjRdJMv_a6Dx8j7rJ42BcXUokWfbSS64DdJ02mIVdpj6hixO3peURlFnDD4GJ6YPR4elsC7E8g9DiIiCiAythmKsIGQFohy8-1_blBnMcT4lkbNSYi08Sb-L0anDg==</pre>
