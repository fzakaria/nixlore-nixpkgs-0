From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.50.1 -> 0.51.0
Date: Wed, 10 Sep 2025 17:48:41 +0000
Message-ID: <441803.c3275947580@nixpkgs.nixlore.dev>
In-Reply-To: <441803@nixpkgs.nixlore.dev>
References: <441803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441803#issuecomment-3275947580
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441803`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/17621897987

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails

  :white_check_mark: 16 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>/build/borders-plus-plus/borderDeco.cpp:140:36: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderBorder(Hyprutils::Math::CBox&amp;, CHyprColor, const float&amp;, const float&amp;, const int&amp;, const float&amp;, float)&#x27;
  140 |         g_pHyprOpenGL-&gt;renderBorder(fullBox, CHyprColor{(uint64_t)**PCOLORS[i]}, **PNATURALROUND ? ORIGINALROUND : rounding, ROUNDINGPOWER, THISBORDERSIZE, a,
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  141 |                                     **PNATURALROUND ? ORIGINALROUND : -1);
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/borderDeco.cpp:140:36: note: there are 2 candidates
In file included from /nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from /build/borders-plus-plus/borderDeco.cpp:5:
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, SBorderRenderData)&#x27;
  222 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate expects 3 arguments, 7 provided
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate 2: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float, SBorderRenderData)&#x27;
  223 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float lerp, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate expects 5 arguments, 7 provided
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hy3
<pre>/build/source/src/Hy3Layout.cpp: In member function &#x27;bool Hy3Layout::shouldRenderSelected(const CWindow*)&#x27;:
/build/source/src/Hy3Layout.cpp:1540:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
 1540 | }
      | ^
[ 55%] Building CXX object CMakeFiles/hy3.dir/src/TabGroup.cpp.o
/build/source/src/TabGroup.cpp:13:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   13 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/Hy3Node.cpp: In member function &#x27;void Hy3Node::recalcSizePosRecursive(bool)&#x27;:
/build/source/src/Hy3Node.cpp:396:16: warning: &#x27;constraint&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  396 |         double ratio_mul =
      |                ^~~~~~~~~
/build/source/src/Hy3Node.cpp:378:16: note: &#x27;constraint&#x27; was declared here
  378 |         double constraint;
      |                ^~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fpwvrh9z69nal4l7xz41iqjbwvx2qmrm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
g++ -Wall --no-gnu-unique -fPIC -std=c++26 -g -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland -I/nix/store/ssshfj3zgwnx3j77spypa7c5v5ixc5sc-pixman-0.46.2/include/pixman-1 -I/nix/store/myrhngjdaz6fxk4izl3phi0l0p7zir61-libdrm-2.4.125-dev/include -I/nix/store/myrhngjdaz6fxk4izl3phi0l0p7zir61-libdrm-2.4.125-dev/include/libdrm -c src/cursor.cpp -o out/cursor.o
src/cursor.cpp: In member function &#x27;SP&lt;Aquamarine::IBuffer&gt; CDynamicCursors::renderHardware(CPointerManager*, SP&lt;CPointerManager::SMonitorPointerState&gt;, SP&lt;CTexture&gt;)&#x27;:
src/cursor.cpp:226:116: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_drmFD&#x27;; did you mean &#x27;m_drm&#x27;?
  226 |         options.multigpu = state-&gt;monitor-&gt;m_output-&gt;getBackend()-&gt;preferredAllocator()-&gt;drmFD() != g_pCompositor-&gt;m_drmFD;
      |                                                                                                                    ^~~~~~~
      |                                                                                                                    m_drm
make: *** [Makefile:21: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>

-- Build files have been written to: /build/hyprbars/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
[ 20%] Building CXX object CMakeFiles/hyprbars.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 40%] Building CXX object CMakeFiles/hyprbars.dir/BarPassElement.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprbars.dir/barDeco.cpp.o
[ 80%] Building CXX object CMakeFiles/hyprbars.dir/main.cpp.o
/build/hyprbars/barDeco.cpp:11:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   11 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:93: CMakeFiles/hyprbars.dir/barDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>[ 40%] Building CXX object CMakeFiles/hyprexpo.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprexpo.dir/overview.cpp.o
[ 80%] Building CXX object CMakeFiles/hyprexpo.dir/main.cpp.o
/build/hyprexpo/overview.cpp:8:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/hyprexpo/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/hyprexpo/main.cpp:222:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  222 |     HyprlandAPI::addDispatcher(PHANDLE, &quot;hyprexpo:expo&quot;, onExpoDispatcher);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprexpo/globals.hpp:3,
                 from /build/hyprexpo/main.cpp:11:
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
/build/hyprfocus/main.cpp:14:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   14 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[10/14] Compiling C++ object src/libhyprgrass.so.p/TouchVisualizer.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/TouchVisualizer.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/v59n2hyk6vlyjffs76bnrrwv8pvaqgrk-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/3byakr84qz83kd9bzvlahfc8bc1hfmdb-glm-1.0.1/include -I/nix/store/ssshfj3zgwnx3j77spypa7c5v5ixc5sc-pixman-0.46.2/include/pixman-1 -I/nix/store/sjrgmkq1ad15z3w6g0am0avk3mwhwb2j-libinput-1.29.0-dev/include -I/nix/store/799yc9m4iflqpnaw831zc586zwc5k36a-wayland-1.24.0-dev/include -I/nix/store/y300dk1dnb8rkl9vnm4zv0ih6jffidyb-libxkbcommon-1.11.0-dev/include -I/nix/store/myrhngjdaz6fxk4izl3phi0l0p7zir61-libdrm-2.4.125-dev/include -I/nix/store/myrhngjdaz6fxk4izl3phi0l0p7zir61-libdrm-2.4.125-dev/include/libdrm -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/TouchVisualizer.cpp.o -MF src/libhyprgrass.so.p/TouchVisualizer.cpp.o.d -o src/libhyprgrass.so.p/TouchVisualizer.cpp.o -c ../src/TouchVisualizer.cpp
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onRender()&#x27;:
../src/TouchVisualizer.cpp:57:37: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;&amp;, Hyprutils::Math::CBox&amp;, float, int, bool)&#x27;
   57 |         g_pHyprOpenGL-&gt;renderTexture(this-&gt;texture, dmg, 1.f, 0, true);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp:57:37: note: there is 1 candidate
In file included from /nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from ../src/TouchVisualizer.cpp:2:
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;, const Hyprutils::Math::CBox&amp;, STextureRenderData)&#x27;
  220 |     void         renderTexture(SP&lt;CTexture&gt;, const CBox&amp;, STextureRenderData data);
      |                  ^~~~~~~~~~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate expects 3 arguments, 5 provided
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>../src/main.cpp:460:23: note: there are 3 candidates
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/rh6p5npx4s8ws6w9ymxkdh8knlygn9zw-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>/build/hyprtrails/trail.cpp:248:83: warning: narrowing conversion of &#x27;((PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realPosition.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y + PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realSize.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y) / pMonitor.Hyprutils::Memory::CSharedPointer&lt;CMonitor&gt;::operator-&gt;()-&gt;CMonitor::m_size.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;double&#x27; to &#x27;float&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  248 |             (PWINDOW-&gt;m_realPosition-&gt;value().y + PWINDOW-&gt;m_realSize-&gt;value().y) / pMonitor-&gt;m_size.y};
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp: In member function &#x27;virtual void CTrail::damageEntire()&#x27;:
/build/hyprtrails/trail.cpp:335:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::x - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:335:66: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::y - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowSize.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::bottomRight.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:95: warning: narrowing conversion of &#x27;(int)((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails

  :white_check_mark: 16 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `aarch64-linux`

hyprlandPlugins.borders-plus-plus
<pre>/build/borders-plus-plus/borderDeco.cpp:140:36: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderBorder(Hyprutils::Math::CBox&amp;, CHyprColor, const float&amp;, const float&amp;, const int&amp;, const float&amp;, float)&#x27;
  140 |         g_pHyprOpenGL-&gt;renderBorder(fullBox, CHyprColor{(uint64_t)**PCOLORS[i]}, **PNATURALROUND ? ORIGINALROUND : rounding, ROUNDINGPOWER, THISBORDERSIZE, a,
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  141 |                                     **PNATURALROUND ? ORIGINALROUND : -1);
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/borderDeco.cpp:140:36: note: there are 2 candidates
In file included from /nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from /build/borders-plus-plus/borderDeco.cpp:5:
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, SBorderRenderData)&#x27;
  222 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate expects 3 arguments, 7 provided
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate 2: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float, SBorderRenderData)&#x27;
  223 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float lerp, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate expects 5 arguments, 7 provided
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hy3
<pre>[ 55%] Building CXX object CMakeFiles/hy3.dir/src/TabGroup.cpp.o
/build/source/src/TabGroup.cpp:13:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   13 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/Hy3Layout.cpp: In member function &#x27;bool Hy3Layout::shouldRenderSelected(const CWindow*)&#x27;:
/build/source/src/Hy3Layout.cpp:1540:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
 1540 | }
      | ^
/build/source/src/Hy3Node.cpp: In member function &#x27;void Hy3Node::recalcSizePosRecursive(bool)&#x27;:
/build/source/src/Hy3Node.cpp:396:16: warning: &#x27;constraint&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  396 |         double ratio_mul =
      |                ^~~~~~~~~
/build/source/src/Hy3Node.cpp:378:16: note: &#x27;constraint&#x27; was declared here
  378 |         double constraint;
      |                ^~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fpwvrh9z69nal4l7xz41iqjbwvx2qmrm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
g++ -Wall --no-gnu-unique -fPIC -std=c++26 -g -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland -I/nix/store/rzadpc8cclc3mi2yjrijrr327a85saic-pixman-0.46.2/include/pixman-1 -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include/libdrm -c src/cursor.cpp -o out/cursor.o
src/cursor.cpp: In member function &#x27;SP&lt;Aquamarine::IBuffer&gt; CDynamicCursors::renderHardware(CPointerManager*, SP&lt;CPointerManager::SMonitorPointerState&gt;, SP&lt;CTexture&gt;)&#x27;:
src/cursor.cpp:226:116: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_drmFD&#x27;; did you mean &#x27;m_drm&#x27;?
  226 |         options.multigpu = state-&gt;monitor-&gt;m_output-&gt;getBackend()-&gt;preferredAllocator()-&gt;drmFD() != g_pCompositor-&gt;m_drmFD;
      |                                                                                                                    ^~~~~~~
      |                                                                                                                    m_drm
make: *** [Makefile:21: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>

-- Build files have been written to: /build/hyprbars/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
[ 20%] Building CXX object CMakeFiles/hyprbars.dir/BarPassElement.cpp.o
[ 40%] Building CXX object CMakeFiles/hyprbars.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprbars.dir/barDeco.cpp.o
[ 80%] Building CXX object CMakeFiles/hyprbars.dir/main.cpp.o
/build/hyprbars/barDeco.cpp:11:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   11 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:93: CMakeFiles/hyprbars.dir/barDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>[ 40%] Building CXX object CMakeFiles/hyprexpo.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprexpo.dir/main.cpp.o
[ 80%] Building CXX object CMakeFiles/hyprexpo.dir/overview.cpp.o
/build/hyprexpo/overview.cpp:8:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/hyprexpo/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/hyprexpo/main.cpp:222:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  222 |     HyprlandAPI::addDispatcher(PHANDLE, &quot;hyprexpo:expo&quot;, onExpoDispatcher);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprexpo/globals.hpp:3,
                 from /build/hyprexpo/main.cpp:11:
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
/build/hyprfocus/main.cpp:14:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   14 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[10/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[11/14] Compiling C++ object src/libhyprgrass.so.p/TouchVisualizer.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/TouchVisualizer.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/vx3br87whwm240cv48jlyy3xvfcpw0ip-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/wzp5wab6ckr6cca6p2nbbj69nbrs2nk0-glm-1.0.1/include -I/nix/store/rzadpc8cclc3mi2yjrijrr327a85saic-pixman-0.46.2/include/pixman-1 -I/nix/store/903229sjj042pwyw79k7whh1wcw3mhd3-libinput-1.29.0-dev/include -I/nix/store/4h4kcqihhh2s9xrxmphz0nj9w1rfqm4g-wayland-1.24.0-dev/include -I/nix/store/sal5nwarvrbwbsjsdhs7cc7samzz3jkx-libxkbcommon-1.11.0-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include/libdrm -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/TouchVisualizer.cpp.o -MF src/libhyprgrass.so.p/TouchVisualizer.cpp.o.d -o src/libhyprgrass.so.p/TouchVisualizer.cpp.o -c ../src/TouchVisualizer.cpp
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onRender()&#x27;:
../src/TouchVisualizer.cpp:57:37: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;&amp;, Hyprutils::Math::CBox&amp;, float, int, bool)&#x27;
   57 |         g_pHyprOpenGL-&gt;renderTexture(this-&gt;texture, dmg, 1.f, 0, true);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp:57:37: note: there is 1 candidate
In file included from /nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from ../src/TouchVisualizer.cpp:2:
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;, const Hyprutils::Math::CBox&amp;, STextureRenderData)&#x27;
  220 |     void         renderTexture(SP&lt;CTexture&gt;, const CBox&amp;, STextureRenderData data);
      |                  ^~~~~~~~~~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate expects 3 arguments, 5 provided
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>../src/main.cpp:460:23: note: there are 3 candidates
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/w8dh9cxmcq35b1dmhvnjj4pxk835m508-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>/build/hyprtrails/trail.cpp:248:83: warning: narrowing conversion of &#x27;((PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realPosition.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y + PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realSize.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y) / pMonitor.Hyprutils::Memory::CSharedPointer&lt;CMonitor&gt;::operator-&gt;()-&gt;CMonitor::m_size.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;double&#x27; to &#x27;float&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  248 |             (PWINDOW-&gt;m_realPosition-&gt;value().y + PWINDOW-&gt;m_realSize-&gt;value().y) / pMonitor-&gt;m_size.y};
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp: In member function &#x27;virtual void CTrail::damageEntire()&#x27;:
/build/hyprtrails/trail.cpp:335:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::x - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:335:66: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::y - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowSize.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::bottomRight.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:95: warning: narrowing conversion of &#x27;(int)((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
