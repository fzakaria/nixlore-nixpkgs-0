From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.14.0 -> 0.14.1
Date: Fri, 14 Aug 2026 08:23:16 +0000
Message-ID: <552581.c5291163602@nixpkgs.nixlore.dev>
In-Reply-To: <552581@nixpkgs.nixlore.dev>
References: <552581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552581#issuecomment-5291163602
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552581`
Commit: `8378df25eba5f513857689ce7b8245776d350d98`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 35 packages built:

- aquamarine
- grimblast
- hdrop
- hyprcursor
- hyprgraphics
- hypridle
- hyprland
- hyprland-qt-support
- hyprland-qtutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlang
- hyprlauncher
- hyprlock
- hyprmoncfg
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprsunset
- hyprsysteminfo
- hyprtoolkit
- hyprutils
- hyprwire
- nwg-panel
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchDown(ITouch::SDownEvent)&#x27;:
../src/TouchVisualizer.cpp:66:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   66 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchUp(ITouch::SUpEvent)&#x27;:
../src/TouchVisualizer.cpp:72:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   72 |     g_pCompositor-&gt;scheduleFrameForMonitor(Desktop::focusState()-&gt;monitor());
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:78:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   78 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
[10/15] Compiling C++ object src/libhyprgrass.so.p/ShimTrackpadGestures.cpp.o
[11/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
[12/15] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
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
make: *** [Makefile:9: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    libexecdir   : /nix/store/rig87c09fakkkdqsfy16hcnxsxsr94pn-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/rig87c09fakkkdqsfy16hcnxsxsr94pn-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/rig87c09fakkkdqsfy16hcnxsxsr94pn-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/rig87c09fakkkdqsfy16hcnxsxsr94pn-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/rig87c09fakkkdqsfy16hcnxsxsr94pn-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/vj0z9ncypj0qcp8jdcri68dls27inzm6-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/9l0h95n1w4q46nmmjq0ai0byyrm3281b-hyprland-0.56.2-dev/include -I/nix/store/9l0h95n1w4q46nmmjq0ai0byyrm3281b-hyprland-0.56.2-dev/include/hyprland/protocols -I/nix/store/9l0h95n1w4q46nmmjq0ai0byyrm3281b-hyprland-0.56.2-dev/include/hyprland -I/nix/store/9l0h95n1w4q46nmmjq0ai0byyrm3281b-hyprland-0.56.2-dev/include/hyprland/src -I/nix/store/pyka21jxkbbirdc8wk9gbmfp1azwkhn7-aquamarine-0.14.0-dev/include -I/nix/store/ypf25f10c6k7v81sh05sgqjnvdxvwbzj-cairo-1.18.4-dev/include/cairo -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include/freetype2 -I/nix/store/6ibjf5myh9iwmgf3kslhagzs341s1k4c-freetype-2.14.3-dev/include -I/nix/store/cmnj3ab5gkpfd8lfch0c0zx26jh3zcib-libxcb-1.17.0-dev/include -I/nix/store/532pjsqclspd96s7zpq1gr8iphp9w9al-hyprcursor-0.1.13-dev/include -I/nix/store/lyf7si8aiav6hbylkq1sfr4yf4ghv20w-hyprgraphics-0.5.1-dev/include -I/nix/store/wfhzqc9y79jirx6ywrcp0bx5m1ffjhb6-hyprlang-0.6.8-dev/include -I/nix/store/8h5xzjhi09i5mjq814srn9ml15gqnrxi-hyprutils-0.14.1-dev/include -I/nix/store/z4jvvncv5w8w35jq3f5bjxyn1mi97cmd-libglvnd-1.7.0-dev/include -I/nix/store/ildyp9fx1vq8ipdkm6gwb9sjamq35hzs-libdrm-2.4.134-dev/include -I/nix/store/ildyp9fx1vq8ipdkm6gwb9sjamq35hzs-libdrm-2.4.134-dev/include/libdrm -I/nix/store/z380njpj9d2hl07pbs0ih33yfk4j4i25-libinput-1.31.3-dev/include -I/nix/store/lfmxzj3cq0vyfqw9662091n43j2r5pgh-libxkbcommon-1.13.2-dev/include -I/nix/store/a9sak7p65ywm927z3qv3jnwbz9j6f8g4-wayland-1.26.0-dev/include -I/nix/store/fmdbszykmq9p8ydalsv6qjzsh19h2q8s-libxcb-errors-1.0.1-dev/include -I/nix/store/v1n95h8g8r0ankp6hx84xcm5clfl8h1l-libxcb-wm-0.4.2-dev/include -I/nix/store/7lwzk9b6030k49f0pfgwk8qapd7nmkjh-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:204:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  204 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:215:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  215 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/source/main.cpp:133:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_windows&#x27;
  133 |   for (auto &amp;w : g_pCompositor-&gt;m_windows) {
      |                                 ^~~~~~~~~
/build/source/main.cpp: In function &#x27;void pluginExit()&#x27;:
/build/source/main.cpp:147:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_monitors&#x27;
  147 |   for (auto &amp;m : g_pCompositor-&gt;m_monitors)
      |                                 ^~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
