From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.55.3 -> 0.55.4
Date: Thu, 11 Jun 2026 19:37:08 +0000
Message-ID: <530831.c4684264998@nixpkgs.nixlore.dev>
In-Reply-To: <530831@nixpkgs.nixlore.dev>
References: <530831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530831#issuecomment-4684264998
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530831`
Commit: `6a5f30d2338998faee5e41d99cc8db8343592ce7`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 16 packages built:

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
- hyprpanel
- hyprshade
- hyprshell
- hyprshot
- nwg-panel
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hypr-darkwindow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p9d612728yn3qyf44x2y3naniyqclpgw-source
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
build flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
g++ -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/protocols -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/src -I/nix/store/li9pgp8xf28nh8k0066qnc095wlpqhvh-aquamarine-0.12.0-dev/include -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo-1.18.4-dev/include/cairo -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include/freetype2 -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include -I/nix/store/hm1ms40h2srvff9kznnj9rj40cc6qcax-pixman-0.46.4/include/pixman-1 -I/nix/store/6fbkwxv11i13lsgq8w1lzlaxm4c2a90b-libxcb-1.17.0-dev/include -I/nix/store/ywm8wgbb0mi4r900ahjl9n0h4ld30lp9-hyprcursor-0.1.13-dev/include -I/nix/store/ik0jblharj7fx41055pxc1k1g31zqyx9-hyprgraphics-0.5.1-dev/include -I/nix/store/9lss7hs1q6fwzdl7fwylpd1hrpw1ypic-hyprlang-0.6.8-dev/include -I/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include -I/nix/store/0jngqd8asdfjk44si8yalhrrzvyk6azh-libglvnd-1.7.0-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include/libdrm -I/nix/store/a28ipzn9mp73bz8rmj0aamy8hg8zzs17-libinput-1.31.3-dev/include -I/nix/store/rlzm88ay9s27biynqbypdsjb64lypacy-libxkbcommon-1.13.1-dev/include -I/nix/store/v3jm5z02mx668hx7gwd9kwxqxpfyd62i-wayland-1.25.0-dev/include -I/nix/store/z0yk4piqi4m776xrl5m1y1hvsn5g2p8g-libxcb-errors-1.0.1-dev/include -I/nix/store/d1ifwrvdbmlbaf5bdwbx5b2yh9c58sjk-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -MT out/obj/CustomShader.o -MMD -MP -MF out/obj/CustomShader.d -c src/CustomShader.cpp -o out/obj/CustomShader.o
g++ -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/protocols -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland -I/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/src -I/nix/store/li9pgp8xf28nh8k0066qnc095wlpqhvh-aquamarine-0.12.0-dev/include -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo-1.18.4-dev/include/cairo -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include/freetype2 -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include -I/nix/store/hm1ms40h2srvff9kznnj9rj40cc6qcax-pixman-0.46.4/include/pixman-1 -I/nix/store/6fbkwxv11i13lsgq8w1lzlaxm4c2a90b-libxcb-1.17.0-dev/include -I/nix/store/ywm8wgbb0mi4r900ahjl9n0h4ld30lp9-hyprcursor-0.1.13-dev/include -I/nix/store/ik0jblharj7fx41055pxc1k1g31zqyx9-hyprgraphics-0.5.1-dev/include -I/nix/store/9lss7hs1q6fwzdl7fwylpd1hrpw1ypic-hyprlang-0.6.8-dev/include -I/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include -I/nix/store/0jngqd8asdfjk44si8yalhrrzvyk6azh-libglvnd-1.7.0-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include/libdrm -I/nix/store/a28ipzn9mp73bz8rmj0aamy8hg8zzs17-libinput-1.31.3-dev/include -I/nix/store/rlzm88ay9s27biynqbypdsjb64lypacy-libxkbcommon-1.13.1-dev/include -I/nix/store/v3jm5z02mx668hx7gwd9kwxqxpfyd62i-wayland-1.25.0-dev/include -I/nix/store/z0yk4piqi4m776xrl5m1y1hvsn5g2p8g-libxcb-errors-1.0.1-dev/include -I/nix/store/d1ifwrvdbmlbaf5bdwbx5b2yh9c58sjk-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -MT out/obj/Hooks.o -MMD -MP -MF out/obj/Hooks.d -c src/Hooks.cpp -o out/obj/Hooks.o
src/Hooks.cpp: In function &#x27;Hyprutils::Math::CRegion _ns_className_render::hook(Render::CRenderPass*, const Hyprutils::Math::CRegion&amp;)&#x27;:
src/Hooks.cpp:19:79: error: base operand of &#x27;-&gt;&#x27; has non-pointer type &#x27;Render::CRenderPass::SPassElementData&#x27;
   19 |         if (CSurfacePassElement* s = dynamic_cast&lt;CSurfacePassElement*&gt;(elData-&gt;element.get()))
      |                                                                               ^~
make: *** [Makefile:24: out/obj/Hooks.o] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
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
/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/3djf7v5qif45xgw5i88slbj3l21zp946-hyprland-0.55.4-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/imgborders.dir/build.make:107: CMakeFiles/imgborders.dir/ImgUtils.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
