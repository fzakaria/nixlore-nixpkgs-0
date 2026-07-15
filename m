From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use packaged udis86, udis86: update
Date: Wed, 15 Jul 2026 21:27:51 +0000
Message-ID: <542362.c4985435811@nixpkgs.nixlore.dev>
In-Reply-To: <542362@nixpkgs.nixlore.dev>
References: <542362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542362#issuecomment-4985435811
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542362`
Commit: `bac0482f6f9b29e08be362063e6b143888f068cf`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 24 packages built:

- factor-lang (factor-lang-0_101, factorPackages-0_101.factor-lang, factorPackages.factor-lang)
- factor-lang-0_100 (factorPackages-0_100.factor-lang)
- factor-lang-0_99 (factorPackages-0_99.factor-lang)
- factorPackages-0_100.factor-no-gui
- factorPackages.factor-no-gui (factorPackages-0_101.factor-no-gui)
- factorPackages-0_99.factor-no-gui
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprpanel
- hyprshade
- hyprshell
- hyprshot
- nwg-panel
- udis86
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j8
[1/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/rys3fr1yclx7ml9cs1bblslxh73l281j-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/include -I/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/include/pixman-1 -I/nix/store/arlmhkj06cj0sf1vmvj7zbkha1r5kj2k-libinput-1.31.3-dev/include -I/nix/store/dnyi059nwg0fyv3iz2npr578p20mwl0d-wayland-1.25.0-dev/include -I/nix/store/8xfv740cirnhdi4ywby3rnwv4yn7p5dx-libxkbcommon-1.13.2-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include/libdrm -I/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include -I/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland/protocols -I/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland -I/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland/src -I/nix/store/k5cv7h80hb2p1lf4hxf9wplr0kcx1mrc-aquamarine-0.12.1-dev/include -I/nix/store/w62n1ddvi36nk5sl9am3n758cm542q3z-cairo-1.18.4-dev/include/cairo -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include/freetype2 -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include -I/nix/store/78mq8ngpxjz6r0cwlmj6hpcf59gl70db-libxcb-1.17.0-dev/include -I/nix/store/qw3nagkrckpxrm61kcap39a70rnpf0gj-hyprcursor-0.1.13-dev/include -I/nix/store/rjhfai6r4l6hmnbfsygxhw6bd28zx738-hyprgraphics-0.5.1-dev/include -I/nix/store/c6k5gzbhhz0vvgxjxlms5nip6w2bafrn-hyprlang-0.6.8-dev/include -I/nix/store/101fcn697axgsvbd9fz8mq7bs1cyri15-hyprutils-0.13.1-dev/include -I/nix/store/6jgj49a3i2jrb9qfx7l6kq32hs6jbmsh-libglvnd-1.7.0-dev/include -I/nix/store/akjf3zbiria8qadc5avqc4mxzg55sn6y-libxcb-errors-1.0.1-dev/include -I/nix/store/hmmizf7yyibra4kjqx04m0zc08fw53p2-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
In file included from ../src/main.cpp:1:
../src/GestureManager.hpp:7:10: fatal error: hyprland/src/config/ConfigDataValues.hpp: No such file or directory
    7 | #include &lt;hyprland/src/config/ConfigDataValues.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[2/14] Compiling C++ object src/gestures/libgestures.a.p/Shared.cpp.o
[3/14] Compiling C++ object src/gestures/libgestures.a.p/DragGesture.cpp.o
[4/14] Compiling C++ object src/gestures/libgestures.a.p/CompletedGesture.cpp.o
[5/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[6/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[7/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[8/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
  140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string&amp; name, const Hyprlang::CConfigValue&amp; value);
      |                                 ^~~~~~~~~~~~~~
../src/main.cpp: In function &#x27;void pluginExit()&#x27;:
../src/main.cpp:539:23: error: &#x27;g_pConfigManager&#x27; was not declared in this scope; did you mean &#x27;g_pInputManager&#x27;?
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                       ^~~~~~~~~~~~~~~~
      |                       g_pInputManager
../src/main.cpp: In lambda function:
../src/main.cpp:539:99: error: invalid use of incomplete type &#x27;const struct SWorkspaceRule&#x27;
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                                                                                                   ^~~~
/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>/nix/store/101fcn697axgsvbd9fz8mq7bs1cyri15-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/build/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/101fcn697axgsvbd9fz8mq7bs1cyri15-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/a6rgcxm0qd7qfg8gahwq5ni7d2w1kfwl-hyprland-0.55.4-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
