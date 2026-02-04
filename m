From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwire: 0.2.1 -> 0.3.0
Date: Wed, 04 Feb 2026 15:12:17 +0000
Message-ID: <486939.c3848027435@nixpkgs.nixlore.dev>
In-Reply-To: <486939@nixpkgs.nixlore.dev>
References: <486939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486939#issuecomment-3848027435
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486939`
Commit: `0dfde91d9af17134a4450d6e0ecc3eda14bcdfef`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace

  :white_check_mark: 29 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlauncher
- hyprpanel
- hyprpaper
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprwire
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace

  :white_check_mark: 29 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlauncher
- hyprpanel
- hyprpaper
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprwire
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>[4/14] Compiling C++ object src/libhyprgrass.so.p/GestureManager.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/GestureManager.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/f8cn9xwgvcvcik0sdjf6rigz519clyzq-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/kd966dfwmjvg89gk3gzb17b1056lvmv7-glm-1.0.2/include -I/nix/store/fzlg63ychmmpwvb71asyp7x2n83kllv3-pixman-0.46.4/include/pixman-1 -I/nix/store/jqrkrmvl7rscda7zrs8qy3vf2n1r2qpr-libinput-1.29.2-dev/include -I/nix/store/py742dlf2lknyw7p25xh6jc2vkappw5f-wayland-1.24.0-dev/include -I/nix/store/vi6gkki39fqlm3fhvrgkgfpb2b4f4x89-libxkbcommon-1.11.0-dev/include -I/nix/store/1hj17j5wchcgybd0654xk32806f7188p-libdrm-2.4.131-dev/include -I/nix/store/1hj17j5wchcgybd0654xk32806f7188p-libdrm-2.4.131-dev/include/libdrm -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/protocols -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland -I/nix/store/fw5iijckkp4461kqcf0fva84zyp70ycr-aquamarine-0.10.0-dev/include -I/nix/store/bvk4cw5w1h1nw6fy1z7zn2hqkvcc6d2i-cairo-1.18.4-dev/include/cairo -I/nix/store/d4i1vzn8wsna9rjcc2h55qcsnd8mg815-freetype-2.13.3-dev/include/freetype2 -I/nix/store/d4i1vzn8wsna9rjcc2h55qcsnd8mg815-freetype-2.13.3-dev/include -I/nix/store/p5njybaid5r8bzxg7h720icgf4jx105z-libxcb-1.17.0-dev/include -I/nix/store/my10c1hk4fwxy4bcwi397y7p7dixr20q-hyprcursor-0.1.13-dev/include -I/nix/store/hhn300zq3g0i30knaij7fzz8w0adghms-hyprgraphics-0.5.0-dev/include -I/nix/store/5y6n1facia0kc8vk1xck03i6bqydcj5y-hyprlang-0.6.8-dev/include -I/nix/store/vr4sg7p83yiba8lrq5gf0z1bx2smdsiw-hyprutils-0.11.0-dev/include -I/nix/store/q9fb1ps2fxa8p4n13mbsijz9w0svhsd4-libglvnd-1.7.0-dev/include -I/nix/store/c888cy6q7mm533i0y9rdpqfvgday6nwq-libxcb-errors-1.0.1-dev/include -I/nix/store/n5n86vi5q9ibnd92hpd5gaym535xnsav-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:2:
../src/HyprLogger.hpp:2:10: fatal error: hyprland/src/debug/Log.hpp: No such file or directory
    2 | #include &lt;hyprland/src/debug/Log.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[5/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/f8cn9xwgvcvcik0sdjf6rigz519clyzq-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/kd966dfwmjvg89gk3gzb17b1056lvmv7-glm-1.0.2/include -I/nix/store/fzlg63ychmmpwvb71asyp7x2n83kllv3-pixman-0.46.4/include/pixman-1 -I/nix/store/jqrkrmvl7rscda7zrs8qy3vf2n1r2qpr-libinput-1.29.2-dev/include -I/nix/store/py742dlf2lknyw7p25xh6jc2vkappw5f-wayland-1.24.0-dev/include -I/nix/store/vi6gkki39fqlm3fhvrgkgfpb2b4f4x89-libxkbcommon-1.11.0-dev/include -I/nix/store/1hj17j5wchcgybd0654xk32806f7188p-libdrm-2.4.131-dev/include -I/nix/store/1hj17j5wchcgybd0654xk32806f7188p-libdrm-2.4.131-dev/include/libdrm -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/protocols -I/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland -I/nix/store/fw5iijckkp4461kqcf0fva84zyp70ycr-aquamarine-0.10.0-dev/include -I/nix/store/bvk4cw5w1h1nw6fy1z7zn2hqkvcc6d2i-cairo-1.18.4-dev/include/cairo -I/nix/store/d4i1vzn8wsna9rjcc2h55qcsnd8mg815-freetype-2.13.3-dev/include/freetype2 -I/nix/store/d4i1vzn8wsna9rjcc2h55qcsnd8mg815-freetype-2.13.3-dev/include -I/nix/store/p5njybaid5r8bzxg7h720icgf4jx105z-libxcb-1.17.0-dev/include -I/nix/store/my10c1hk4fwxy4bcwi397y7p7dixr20q-hyprcursor-0.1.13-dev/include -I/nix/store/hhn300zq3g0i30knaij7fzz8w0adghms-hyprgraphics-0.5.0-dev/include -I/nix/store/5y6n1facia0kc8vk1xck03i6bqydcj5y-hyprlang-0.6.8-dev/include -I/nix/store/vr4sg7p83yiba8lrq5gf0z1bx2smdsiw-hyprutils-0.11.0-dev/include -I/nix/store/q9fb1ps2fxa8p4n13mbsijz9w0svhsd4-libglvnd-1.7.0-dev/include -I/nix/store/c888cy6q7mm533i0y9rdpqfvgday6nwq-libxcb-errors-1.0.1-dev/include -I/nix/store/n5n86vi5q9ibnd92hpd5gaym535xnsav-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:11:10: fatal error: hyprland/src/debug/Log.hpp: No such file or directory
   11 | #include &lt;hyprland/src/debug/Log.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[9/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>  515 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:toggle&quot;, ::dispatchToggleOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginSystem.hpp:6,
                 from src/main.cpp:1:
/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:516:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  516 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:open&quot;, ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:517:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  517 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:close&quot;, ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/2wsnznfmcfavxzkdwxnnykgvmjnqg98n-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>

---

Error logs: `aarch64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp:70:59: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   70 |     g_pCompositor-&gt;scheduleFrameForMonitor(g_pCompositor-&gt;m_lastMonitor.lock());
      |                                                           ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:74:57: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   74 |     auto mon                           = g_pCompositor-&gt;m_lastMonitor.lock();
      |                                                         ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp:75:100: error: no match for &#x27;operator=&#x27; (operand types are &#x27;std::unordered_map&lt;int, FingerPos&gt;::mapped_type&#x27; {aka &#x27;FingerPos&#x27;} and &#x27;&lt;brace-enclosed initializer list&gt;&#x27;)
   75 |     this-&gt;finger_positions[ev.touchID] = {ev.pos * mon-&gt;m_pixelSize + mon-&gt;m_position, std::nullopt};
      |                                                                                                    ^
../src/TouchVisualizer.cpp:75:100: note: there are 2 candidates
In file included from ../src/TouchVisualizer.cpp:1:
../src/TouchVisualizer.hpp:5:8: note: candidate 1: &#x27;constexpr FingerPos&amp; FingerPos::operator=(const FingerPos&amp;)&#x27;
    5 | struct FingerPos {
      |        ^~~~~~~~~
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const FingerPos&amp;&#x27;
../src/TouchVisualizer.hpp:5:8: note: candidate 2: &#x27;constexpr FingerPos&amp; FingerPos::operator=(FingerPos&amp;&amp;)&#x27;
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;FingerPos&amp;&amp;&#x27;
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>  515 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:toggle&quot;, ::dispatchToggleOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/nvj5hxrb7riz2v1y006k692c5y8c4rm5-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginSystem.hpp:6,
                 from src/main.cpp:1:
/nix/store/nvj5hxrb7riz2v1y006k692c5y8c4rm5-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:516:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  516 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:open&quot;, ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/nvj5hxrb7riz2v1y006k692c5y8c4rm5-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:517:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  517 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:close&quot;, ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/nvj5hxrb7riz2v1y006k692c5y8c4rm5-hyprland-0.53.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>
