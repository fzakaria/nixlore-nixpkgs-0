From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: 0.1.6 -> 0.2.0
Date: Fri, 17 Oct 2025 05:03:20 +0000
Message-ID: <452811.c3413901929@nixpkgs.nixlore.dev>
In-Reply-To: <452811@nixpkgs.nixlore.dev>
References: <452811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452811#issuecomment-3413901929
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452811`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18582635915

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprlandPlugins.hyprgrass

  :white_check_mark: 31 packages built:

- grimblast
- hdrop
- hyprgraphics
- hyprgraphics.dev
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlock
- hyprpanel
- hyprpaper
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-panel
- nwg-panel.dist
- tests.pkgs-lib
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[10/14] Compiling C++ object src/libhyprgrass.so.p/TouchVisualizer.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/TouchVisualizer.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/kygik9x7h9a1m5si3fwn9q3han1h5adq-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/k9wgl5dqj4bg8c98gdw0w57z8rbg1819-glm-1.0.1/include -I/nix/store/xi04j07bl6bbckky5n8a1k06spxxfg9i-pixman-0.46.4/include/pixman-1 -I/nix/store/lvjjbwl7k3gkwgvzm2gk8x2ak5x9ypyi-libinput-1.29.1-dev/include -I/nix/store/v7jn3cy1wjaf9pm60ix9y6dfma0bj4a3-wayland-1.24.0-dev/include -I/nix/store/xvzhnfwxvl480qpjxm83wwhd287b3lgm-libxkbcommon-1.11.0-dev/include -I/nix/store/22qgb8p593613861117ay4gzmf9b7rns-libdrm-2.4.125-dev/include -I/nix/store/22qgb8p593613861117ay4gzmf9b7rns-libdrm-2.4.125-dev/include/libdrm -I/nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include -I/nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include/hyprland/protocols -I/nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include/hyprland -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/TouchVisualizer.cpp.o -MF src/libhyprgrass.so.p/TouchVisualizer.cpp.o.d -o src/libhyprgrass.so.p/TouchVisualizer.cpp.o -c ../src/TouchVisualizer.cpp
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onRender()&#x27;:
../src/TouchVisualizer.cpp:57:37: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;&amp;, Hyprutils::Math::CBox&amp;, float, int, bool)&#x27;
   57 |         g_pHyprOpenGL-&gt;renderTexture(this-&gt;texture, dmg, 1.f, 0, true);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp:57:37: note: there is 1 candidate
In file included from /nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from ../src/TouchVisualizer.cpp:2:
/nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;, const Hyprutils::Math::CBox&amp;, STextureRenderData)&#x27;
  220 |     void         renderTexture(SP&lt;CTexture&gt;, const CBox&amp;, STextureRenderData data);
      |                  ^~~~~~~~~~~~~
/nix/store/slgb92nzqaz7n8bavjdwh4arscih90xg-hyprland-0.51.1-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate expects 3 arguments, 5 provided
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprlandPlugins.hyprgrass

  :white_check_mark: 31 packages built:

- grimblast
- hdrop
- hyprgraphics
- hyprgraphics.dev
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlock
- hyprpanel
- hyprpaper
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-panel
- nwg-panel.dist
- tests.pkgs-lib
- xdg-desktop-portal-hyprland

---

Error logs: `aarch64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[10/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[11/14] Compiling C++ object src/libhyprgrass.so.p/TouchVisualizer.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/TouchVisualizer.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/pgicqfmn72pdik3k2m6irz2l4cqz8rh3-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/xk9w9rki0xhyardl9qsdvs8j992jggzk-glm-1.0.1/include -I/nix/store/bvxppq4imcwlp8fnicj90qshmq14hr1y-pixman-0.46.4/include/pixman-1 -I/nix/store/rsc11lwhk43fs9nlabmbb1qn4b9zn5pp-libinput-1.29.1-dev/include -I/nix/store/14pf9cl6wn7jl6kw80w6j38xd8fyhwfp-wayland-1.24.0-dev/include -I/nix/store/7c87zzbmaxmzmafj103gl3al2agy2x0s-libxkbcommon-1.11.0-dev/include -I/nix/store/szgbvnqys4gyzrzpky5bh6fs4gvblf8a-libdrm-2.4.125-dev/include -I/nix/store/szgbvnqys4gyzrzpky5bh6fs4gvblf8a-libdrm-2.4.125-dev/include/libdrm -I/nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include -I/nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include/hyprland/protocols -I/nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include/hyprland -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/TouchVisualizer.cpp.o -MF src/libhyprgrass.so.p/TouchVisualizer.cpp.o.d -o src/libhyprgrass.so.p/TouchVisualizer.cpp.o -c ../src/TouchVisualizer.cpp
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onRender()&#x27;:
../src/TouchVisualizer.cpp:57:37: error: no matching function for call to &#x27;CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;&amp;, Hyprutils::Math::CBox&amp;, float, int, bool)&#x27;
   57 |         g_pHyprOpenGL-&gt;renderTexture(this-&gt;texture, dmg, 1.f, 0, true);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp:57:37: note: there is 1 candidate
In file included from /nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from ../src/TouchVisualizer.cpp:2:
/nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderTexture(SP&lt;CTexture&gt;, const Hyprutils::Math::CBox&amp;, STextureRenderData)&#x27;
  220 |     void         renderTexture(SP&lt;CTexture&gt;, const CBox&amp;, STextureRenderData data);
      |                  ^~~~~~~~~~~~~
/nix/store/dnjckqyzgsjm6axrp65mj2qlw1zn8g9p-hyprland-0.51.1-dev/include/hyprland/src/render/OpenGL.hpp:220:18: note: candidate expects 3 arguments, 5 provided
[12/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib
