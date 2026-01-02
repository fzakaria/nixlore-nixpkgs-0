From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.53.0 -> 0.53.1
Date: Fri, 02 Jan 2026 21:50:31 +0000
Message-ID: <476380.c3706283288@nixpkgs.nixlore.dev>
In-Reply-To: <476380@nixpkgs.nixlore.dev>
References: <476380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476380#issuecomment-3706283288
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476380`
Commit: `721147581bdb31ac6817a9152f6454675b15afae`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 22 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hy3
<pre>      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/Hy3Node.cpp:12:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include &lt;hyprland/src/desktop/Window.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
In file included from /build/source/src/Hy3Layout.hpp:32,
                 from /build/source/src/globals.hpp:9,
                 from /build/source/src/dispatchers.cpp:9:
/build/source/src/Hy3Node.hpp:10:10: fatal error: hyprland/src/desktop/Window.hpp: No such file or directory
   10 | #include &lt;hyprland/src/desktop/Window.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>   25 |             Debug::log(ERR, &quot;Failed to edit GLSL Code, no gl_FragColor:\n{}&quot;, source);
      |             ^~~~~
src/Helpers.cpp:25:24: error: &#x27;ERR&#x27; was not declared in this scope; did you mean &#x27;Log::ERR&#x27;?
   25 |             Debug::log(ERR, &quot;Failed to edit GLSL Code, no gl_FragColor:\n{}&quot;, source);
      |                        ^~~
      |                        Log::ERR
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/debug/log/Logger.hpp:57:54: note: &#x27;Log::ERR&#x27; declared here
   57 |     inline constexpr const Hyprutils::CLI::eLogLevel ERR   = Hyprutils::CLI::LOG_ERR;
      |                                                      ^~~
src/Helpers.cpp:33:9: error: &#x27;Debug&#x27; has not been declared
   33 |         Debug::log(ERR, &quot;Failed to edit GLSL Code, no main function: {}&quot;, source);
      |         ^~~~~
src/Helpers.cpp:33:20: error: &#x27;ERR&#x27; was not declared in this scope; did you mean &#x27;Log::ERR&#x27;?
   33 |         Debug::log(ERR, &quot;Failed to edit GLSL Code, no main function: {}&quot;, source);
      |                    ^~~
      |                    Log::ERR
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/debug/log/Logger.hpp:57:54: note: &#x27;Log::ERR&#x27; declared here
   57 |     inline constexpr const Hyprutils::CLI::eLogLevel ERR   = Hyprutils::CLI::LOG_ERR;
      |                                                      ^~~
make: *** [Makefile:23: out/obj/Helpers.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ywgba7vqr1qq429c7jxa3zgkl4yn8964-source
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
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
g++ -Wall --no-gnu-unique -fPIC -std=c++26 -g -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include/src -I/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include -I/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/protocols -I/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland -I/nix/store/4vigcm2k5lzy2z7snxd8qx5skphcfmcc-aquamarine-0.10.0-dev/include -I/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include -I/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/include/pixman-1 -I/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include -I/nix/store/ry50jy50p778cg2qvhax2n17k0z0f3j6-hyprcursor-0.1.13-dev/include -I/nix/store/03mgq8z3impr8a8m7l20v028r5s49j65-hyprgraphics-0.5.0-dev/include -I/nix/store/lvb90lx31f82sbi9lrbgc5sr36rg1rlg-hyprlang-0.6.7-dev/include -I/nix/store/bwl7z9rja5lqgcsw5ka0855babqncl09-hyprutils-0.11.0-dev/include -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include/libdrm -I/nix/store/pa3asawv8vx96lz2zsm89rrg13flr4wk-libinput-1.29.2-dev/include -I/nix/store/5s110bxdr4jvxi3wjd2dwwjv9inn8ddp-libxkbcommon-1.11.0-dev/include -I/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/include -I/nix/store/4sqasb5zj8ifm25sln80198l9rgrax4x-libxcb-errors-1.0.1-dev/include -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include -c src/cursor.cpp -o out/cursor.o
In file included from src/cursor.cpp:12:
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/managers/CursorManager.hpp:10:10: fatal error: managers/eventLoop/EventLoopManager.hpp: No such file or directory
   10 | #include &quot;managers/eventLoop/EventLoopManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:21: out/cursor.o] Error 1</pre>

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
In file included from /nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginSystem.hpp:6,
                 from src/main.cpp:1:
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:516:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  516 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:open&quot;, ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:517:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  517 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:close&quot;, ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/myg7k352bwk0v2njrdjqwgpadbqf2chr-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>  426 |     Debug::log(LOG, &quot;[hyprsplit] monitor removed {}&quot;, pMonitor-&gt;m_name);
      |                ^~~
      |                Log
../src/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
../src/main.cpp:485:5: error: &#x27;Debug&#x27; has not been declared
  485 |     Debug::log(LOG, &quot;[hyprsplit] plugin init&quot;);
      |     ^~~~~
../src/main.cpp:485:16: error: &#x27;LOG&#x27; was not declared in this scope; did you mean &#x27;Log&#x27;?
  485 |     Debug::log(LOG, &quot;[hyprsplit] plugin init&quot;);
      |                ^~~
      |                Log
../src/main.cpp: In function &#x27;void pluginExit()&#x27;:
../src/main.cpp:490:5: error: &#x27;Debug&#x27; has not been declared
  490 |     Debug::log(LOG, &quot;[hyprsplit] plugin exit&quot;);
      |     ^~~~~
../src/main.cpp:490:16: error: &#x27;LOG&#x27; was not declared in this scope; did you mean &#x27;Log&#x27;?
  490 |     Debug::log(LOG, &quot;[hyprsplit] plugin exit&quot;);
      |                ^~~
      |                Log
ninja: build stopped: subcommand failed.</pre>
