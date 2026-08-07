From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16: 16.1.0 -> 16.2.0
Date: Fri, 07 Aug 2026 15:16:38 +0000
Message-ID: <550182.c5218824989@nixpkgs.nixlore.dev>
In-Reply-To: <550182@nixpkgs.nixlore.dev>
References: <550182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550182#issuecomment-5218824989
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550182`
Commit: `7583ee2e137de54199851946821250ba0b9d76c1`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- gnat16Packages.gpr2
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders
- tests.cc-wrapper.supported

  :white_check_mark: 63 packages built:

- aquamarine
- fastStdenv (gcc16Stdenv)
- gcc16
- gccgo16
- gfortran16
- gnat16
- gnat16Packages.gnatcoll-core
- gnat16Packages.gnatcoll-cpp
- gnat16Packages.gnatcoll-db2ada
- gnat16Packages.gnatcoll-gmp
- gnat16Packages.gnatcoll-iconv
- gnat16Packages.gnatcoll-lzma
- gnat16Packages.gnatcoll-omp
- gnat16Packages.gnatcoll-postgres
- gnat16Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-readline
- gnat16Packages.gnatcoll-sql
- gnat16Packages.gnatcoll-sqlite
- gnat16Packages.gnatcoll-syslog
- gnat16Packages.gnatcoll-xref
- gnat16Packages.gnatcoll-zlib
- gnat16Packages.gnatinspect
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada
- grimblast
- hdrop
- hyprcursor
- hyprgraphics
- hypridle
- hyprland
- hyprland-protocols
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
- hyprwayland-scanner
- hyprwire
- nwg-panel
- tests.cc-wrapper.gccTests.gcc16Stdenv
- tests.config-nix-unit
- xdg-desktop-portal-hyprland

---

Error logs: `aarch64-linux`

gnat16Packages.gpr2
<pre>gpr2-log.ads:145:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-project-import-set.ads:95:09: error: completion of nonlimited type cannot be limited
gpr2-project-import-set.ads:95:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type

   compilation of gpr2-kb-embedded.adb failed
   compilation of gpr2-project_parser-create.adb failed
   compilation of gpr2-tree_internal-view_builder.adb failed
   compilation of gpr2-view_internal.adb failed
   compilation of gpr2-project_parser.adb failed
   compilation of gpr2-pack_internal.ads failed
   compilation of gpr2-project_parser-registry.adb failed
   compilation of gpr2-project_parser-set.ads failed
   compilation of gpr2-tree_internal.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>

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
<pre>    libexecdir   : /nix/store/an0n0qvz3rzshxlcyvppysk8hwq6hyqz-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/an0n0qvz3rzshxlcyvppysk8hwq6hyqz-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/an0n0qvz3rzshxlcyvppysk8hwq6hyqz-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/an0n0qvz3rzshxlcyvppysk8hwq6hyqz-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/an0n0qvz3rzshxlcyvppysk8hwq6hyqz-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/pfc9h7fcyig6zx1f8k8ngf69kzbzbbpi-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j20
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/nn1mwv1wwbz5a1q50bjjlm2xsgbjs6jd-hyprland-0.56.1-dev/include -I/nix/store/nn1mwv1wwbz5a1q50bjjlm2xsgbjs6jd-hyprland-0.56.1-dev/include/hyprland/protocols -I/nix/store/nn1mwv1wwbz5a1q50bjjlm2xsgbjs6jd-hyprland-0.56.1-dev/include/hyprland -I/nix/store/nn1mwv1wwbz5a1q50bjjlm2xsgbjs6jd-hyprland-0.56.1-dev/include/hyprland/src -I/nix/store/nyxr9vsml8rhjwalz1zzk29hqw3fm2wk-aquamarine-0.14.0-dev/include -I/nix/store/5y04998k50mcjs0axhqp6k4yas7hxpp4-cairo-1.18.4-dev/include/cairo -I/nix/store/dc456m7dy61bqd3ldg0n65magnjqhzv4-freetype-2.14.3-dev/include/freetype2 -I/nix/store/dc456m7dy61bqd3ldg0n65magnjqhzv4-freetype-2.14.3-dev/include -I/nix/store/sa773pzl9qva2c40cyvx473z5vhrkf0g-libxcb-1.17.0-dev/include -I/nix/store/50kscnl3lvi809m33dnfb2qjfz221ldg-hyprcursor-0.1.13-dev/include -I/nix/store/wn6xz9avaahhjalnqf7rqvj6adp6gxj5-hyprgraphics-0.5.1-dev/include -I/nix/store/aykaam6dzd29irdc0wbbykd7g1risr5j-hyprlang-0.6.8-dev/include -I/nix/store/bb836jvzgjkngfsqkx7p4gqs9lykbp4l-hyprutils-0.14.0-dev/include -I/nix/store/9z85a9rr4c9qk78qnkg64d4jpiqz0iad-libglvnd-1.7.0-dev/include -I/nix/store/afwwywq9mvspc0cj3bk4hs0w57gsichs-libdrm-2.4.134-dev/include -I/nix/store/afwwywq9mvspc0cj3bk4hs0w57gsichs-libdrm-2.4.134-dev/include/libdrm -I/nix/store/m0aj6nmbyj9h258y02qvmbnbps5q9r9n-libinput-1.31.3-dev/include -I/nix/store/hkf10j66p2s6zra1crzjdxpj2583rjkv-libxkbcommon-1.13.2-dev/include -I/nix/store/dy1a3i6y36r4ahq7w9n2za5w50bvawc2-wayland-1.26.0-dev/include -I/nix/store/d9md4w5f4xpg8wxinciawrayaklsabqy-libxcb-errors-1.0.1-dev/include -I/nix/store/vzgpvy1z2d5qlqlx68cy5bcb0sqjipnw-libxcb-wm-0.4.2-dev/include -I/nix/store/39xwhj77hn0hkfzrr4lnli0vx601114p-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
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
