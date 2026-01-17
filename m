From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 7.0.0 -> 7.0.1
Date: Sat, 17 Jan 2026 01:47:44 +0000
Message-ID: <480874.c3762482420@nixpkgs.nixlore.dev>
In-Reply-To: <480874@nixpkgs.nixlore.dev>
References: <480874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480874#issuecomment-3762482420
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480874`
Commit: `2befdf88a8488a39fa461735dc888d6a52db2c13`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- vicinae

  :white_check_mark: 17 packages built:

- contour
- contour.terminfo
- glaze
- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-panel
- nwg-panel.dist
- termbench-pro
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/borders-plus-plus/BorderppPassElement.cpp:2:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/borders-plus-plus/borderDeco.cpp:3:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:79: CMakeFiles/borders-plus-plus.dir/BorderppPassElement.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.csgo-vulkan-fix
<pre>

-- Build files have been written to: /build/csgo-vulkan-fix/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[ 66%] Building CXX object CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/csgo-vulkan-fix.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/csgo-vulkan-fix/main.cpp:5:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hy3
<pre>make[2]: *** [CMakeFiles/hy3.dir/build.make:163: CMakeFiles/hy3.dir/src/render.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/source/src/Hy3Layout.cpp:7:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/source/src/shaders.hpp:4,
                 from /build/source/src/shaders.cpp:1:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:149: CMakeFiles/hy3.dir/src/shaders.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
g++ -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/protocols -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland -I/nix/store/58zbbqarxhy2kyv94s8xf8hjlrcsrdxb-aquamarine-0.10.0-dev/include -I/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include -I/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/include/pixman-1 -I/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include -I/nix/store/s115h1jqrmrf4lp7lgr0yd8pyqx1y30h-hyprcursor-0.1.13-dev/include -I/nix/store/03mgq8z3impr8a8m7l20v028r5s49j65-hyprgraphics-0.5.0-dev/include -I/nix/store/n8almb921sjcdg5w9pjil9vwwkjdnawd-hyprlang-0.6.8-dev/include -I/nix/store/bwl7z9rja5lqgcsw5ka0855babqncl09-hyprutils-0.11.0-dev/include -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include/libdrm -I/nix/store/pa3asawv8vx96lz2zsm89rrg13flr4wk-libinput-1.29.2-dev/include -I/nix/store/5s110bxdr4jvxi3wjd2dwwjv9inn8ddp-libxkbcommon-1.11.0-dev/include -I/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/include -I/nix/store/4sqasb5zj8ifm25sln80198l9rgrax4x-libxcb-errors-1.0.1-dev/include -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -DWLR_USE_UNSTABLE -MT out/obj/Helpers.o -MMD -MP -MF out/obj/Helpers.d -c src/Helpers.cpp -o out/obj/Helpers.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/Renderer.hpp:5,
                 from src/Helpers.h:6,
                 from src/Helpers.cpp:1:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:23: out/obj/Helpers.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kf53m6bf25dyp0k5acs9i7kj0507pscf-source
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
g++ -Wall --no-gnu-unique -fPIC -std=c++26 -g -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/protocols -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src -I/nix/store/58zbbqarxhy2kyv94s8xf8hjlrcsrdxb-aquamarine-0.10.0-dev/include -I/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include -I/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/include/pixman-1 -I/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include -I/nix/store/s115h1jqrmrf4lp7lgr0yd8pyqx1y30h-hyprcursor-0.1.13-dev/include -I/nix/store/03mgq8z3impr8a8m7l20v028r5s49j65-hyprgraphics-0.5.0-dev/include -I/nix/store/n8almb921sjcdg5w9pjil9vwwkjdnawd-hyprlang-0.6.8-dev/include -I/nix/store/bwl7z9rja5lqgcsw5ka0855babqncl09-hyprutils-0.11.0-dev/include -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include/libdrm -I/nix/store/pa3asawv8vx96lz2zsm89rrg13flr4wk-libinput-1.29.2-dev/include -I/nix/store/5s110bxdr4jvxi3wjd2dwwjv9inn8ddp-libxkbcommon-1.11.0-dev/include -I/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/include -I/nix/store/4sqasb5zj8ifm25sln80198l9rgrax4x-libxcb-errors-1.0.1-dev/include -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include -c src/cursor.cpp -o out/cursor.o
In file included from src/cursor.cpp:13:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/managers/CursorManager.hpp:10:10: fatal error: managers/eventLoop/EventLoopManager.hpp: No such file or directory
   10 | #include &quot;managers/eventLoop/EventLoopManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:20: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/hyprbars/barDeco.hpp:6,
                 from /build/hyprbars/barDeco.cpp:1:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:93: CMakeFiles/hyprbars.dir/barDeco.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/hyprbars/BarPassElement.cpp:2:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:79: CMakeFiles/hyprbars.dir/BarPassElement.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/hyprexpo/OverviewPassElement.cpp:2:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprexpo/ExpoGesture.cpp:5:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:79: CMakeFiles/hyprexpo.dir/ExpoGesture.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprfocus/main.cpp:11:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>   16 | #include &quot;wayland.hpp&quot;
      |          ^~~~~~~~~~~~~
compilation terminated.
[4/14] Compiling C++ object src/libhyprgrass.so.p/VecSet.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/VecSet.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/2myrlwf2a4cym8cnfpdwvf7b2aawnwj0-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/wgjgy1czmbdpq7i1p9kmcyhs5bn3p83c-glm-1.0.2/include -I/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/include/pixman-1 -I/nix/store/pa3asawv8vx96lz2zsm89rrg13flr4wk-libinput-1.29.2-dev/include -I/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/include -I/nix/store/5s110bxdr4jvxi3wjd2dwwjv9inn8ddp-libxkbcommon-1.11.0-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include/libdrm -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/protocols -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland -I/nix/store/58zbbqarxhy2kyv94s8xf8hjlrcsrdxb-aquamarine-0.10.0-dev/include -I/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include -I/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include -I/nix/store/s115h1jqrmrf4lp7lgr0yd8pyqx1y30h-hyprcursor-0.1.13-dev/include -I/nix/store/03mgq8z3impr8a8m7l20v028r5s49j65-hyprgraphics-0.5.0-dev/include -I/nix/store/n8almb921sjcdg5w9pjil9vwwkjdnawd-hyprlang-0.6.8-dev/include -I/nix/store/bwl7z9rja5lqgcsw5ka0855babqncl09-hyprutils-0.11.0-dev/include -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/4sqasb5zj8ifm25sln80198l9rgrax4x-libxcb-errors-1.0.1-dev/include -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/VecSet.cpp.o -MF src/libhyprgrass.so.p/VecSet.cpp.o.d -o src/libhyprgrass.so.p/VecSet.cpp.o -c ../src/VecSet.cpp
In file included from ../src/VecSet.hpp:2,
                 from ../src/VecSet.cpp:1:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/core/Seat.hpp:16:10: fatal error: wayland.hpp: No such file or directory
   16 | #include &quot;wayland.hpp&quot;
      |          ^~~~~~~~~~~~~
compilation terminated.
[5/14] Compiling C++ object src/gestures/libgestures.a.p/DragGesture.cpp.o
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Shared.cpp.o
[7/14] Compiling C++ object src/gestures/libgestures.a.p/CompletedGesture.cpp.o
[8/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[9/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[10/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprscrolling/Scrolling.cpp:5:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:79: CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprscrolling/main.cpp:9:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:107: CMakeFiles/hyprscrolling.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprscrolling.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from src/Overview.hpp:2,
                 from src/Render.cpp:1:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from src/Overview.hpp:2,
                 from src/main.cpp:4:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    prefix       : /nix/store/qvi5amb8qdqpfgi4l0v53n0fffbk227m-hyprsplit-0.53.1
    sbindir      : /nix/store/qvi5amb8qdqpfgi4l0v53n0fffbk227m-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/4vxdgiak2ab3s853wz18wj11rmzw8bv6-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/protocols -I//nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland -I/nix/store/58zbbqarxhy2kyv94s8xf8hjlrcsrdxb-aquamarine-0.10.0-dev/include -I/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include -I/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include -I/nix/store/s115h1jqrmrf4lp7lgr0yd8pyqx1y30h-hyprcursor-0.1.13-dev/include -I/nix/store/03mgq8z3impr8a8m7l20v028r5s49j65-hyprgraphics-0.5.0-dev/include -I/nix/store/n8almb921sjcdg5w9pjil9vwwkjdnawd-hyprlang-0.6.8-dev/include -I/nix/store/bwl7z9rja5lqgcsw5ka0855babqncl09-hyprutils-0.11.0-dev/include -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include -I/nix/store/sf0xrxsq0xr2iq96b8awrwwliik5dm6r-libdrm-2.4.129-dev/include/libdrm -I/nix/store/pa3asawv8vx96lz2zsm89rrg13flr4wk-libinput-1.29.2-dev/include -I/nix/store/5s110bxdr4jvxi3wjd2dwwjv9inn8ddp-libxkbcommon-1.11.0-dev/include -I/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/include -I/nix/store/4sqasb5zj8ifm25sln80198l9rgrax4x-libxcb-errors-1.0.1-dev/include -I/nix/store/b8pnb5lbld8bdh50i6sfpdmgjpla0s24-libxcb-wm-0.4.2-dev/include -I/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from ../src/main.cpp:10:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/helpers/Monitor.hpp:19,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/render/OpenGL.hpp:4,
                 from /build/hyprtrails/TrailPassElement.cpp:2:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ColorManagement.hpp:3:10: fatal error: color-management-v1.hpp: No such file or directory
    3 | #include &quot;color-management-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:107: CMakeFiles/hyprtrails.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:79: CMakeFiles/hyprtrails.dir/TrailPassElement.cpp.o] Error 1
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprtrails/trail.cpp:3:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprwinwrap
<pre>

-- Build files have been written to: /build/hyprwinwrap/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprwinwrap.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprwinwrap.dir/main.cpp.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/hyprwinwrap/main.cpp:11:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprwinwrap.dir/build.make:93: CMakeFiles/hyprwinwrap.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprwinwrap.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.xtra-dispatchers
<pre>

-- Build files have been written to: /build/xtra-dispatchers/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/xtra-dispatchers.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/xtra-dispatchers.dir/main.cpp.o
In file included from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/xtra-dispatchers/main.cpp:9:
/nix/store/6386ksh6cra1i2lk7cy9wz8wyzkvh320-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include &quot;content-type-v1.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

vicinae
<pre>[283/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/lib/icon-theme-db/icon-theme-db.cpp.o
[284/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/calculator-service/soulver-core/soulver-core.cpp.o
[285/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/window-manager/window-manager.cpp.o
[286/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/ipc-command-handler.cpp.o
[287/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/extension-boilerplate-generator/extension-boilerplate-generator.cpp.o
[288/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/ui/form/directory-input.cpp.o
[289/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/ui/arg-completer/arg-completer.cpp.o
[290/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/window-manager/hyprland/hypr-listener.cpp.o
[291/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/settings/settings-about.cpp.o
[292/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/ui/file-picker-button/file-picker-button.cpp.o
[293/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/window-manager/hyprland/hyprland.cpp.o
[294/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/settings/general-settings.cpp.o
[295/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/extension/extension-command-runtime.cpp.o
[296/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/lib/program-db/program-db.cpp.o
[297/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/extensions/vicinae/vicinae-extension.cpp.o
[298/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/services/calculator-service/qalculate/qalculate-backend.cpp.o
[299/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/ui/flow-layout/flow-layout.cpp.o
[300/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/extension/requests/ui-request-router.cpp.o
[301/352] Building CXX object vicinae/CMakeFiles/vicinae.dir/src/config/config.cpp.o
ninja: build stopped: subcommand failed.</pre>
