From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x{,-gtk}: apply patch for CVE-2026-39199
Date: Wed, 21 Oct 2026 08:43:27 +0000
Message-ID: <576477.c6311836193@nixpkgs.nixlore.dev>
In-Reply-To: <576477@nixpkgs.nixlore.dev>
References: <576477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576477#issuecomment-6311836193
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576477`
Commit: `a6f34d79884a608ccd06a2d4c7cbecf56a5f2bc5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- snes9x-gtk

  ✅ 1 package built:

- snes9x

---

snes9x-gtk
<pre>FAILED: [code=1] CMakeFiles/jma.dir/build/source/jma/s9x-jma.cpp.o
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/g++ -DDATADIR=\&quot;/nix/store/qc5nipgf6yqwnq4mvgfwygywffzmrvql-snes9x-gtk-1.63/share/snes9x\&quot; -DGETTEXT_PACKAGE=\&quot;snes9x-gtk\&quot; -DHAVE_LIBPNG -DHAVE_MKSTEMP -DHAVE_STDINT_H -DHAVE_STRINGS_H -DJMA_SUPPORT -DNETPLAY_SUPPORT -DRIGHTSHIFT_IS_SAR -DSNES9XLOCALEDIR=\&quot;/nix/store/qc5nipgf6yqwnq4mvgfwygywffzmrvql-snes9x-gtk-1.63/share/locale\&quot; -DSNES9X_GTK -DUNZIP_SUPPORT -DZLIB -I/build/source/gtk/../apu/bapu -I/build/source/gtk/.. -I/build/source/gtk/src -I/build/source/gtk/../external/glad/include -I/build/source/gtk/../external/glslang -I/build/source/gtk/../external/vulkan-headers/include -I/build/source/gtk/../external/VulkanMemoryAllocator-Hpp/include -I/build/source/gtk/../external/stb -I/build/source/gtk/../external/imgui -I/build/source/gtk/../external/fmt/include -O3 -DNDEBUG -std=gnu++17 -Wall -Wno-unused-parameter -Wno-unused-variable -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/b7z0xrx8693jg547rwfi3fazvrm1wkyk-sdl2-compat-2.32.74-dev/include -I/nix/store/b7z0xrx8693jg547rwfi3fazvrm1wkyk-sdl2-compat-2.32.74-dev/include/SDL2 -pthread -I/nix/store/zc6camr52n5kyqs1a32dg4s4vxb57h4a-gtk+3-3.24.52-dev/include/gtk-3.0/unix-print -I/nix/store/zc6camr52n5kyqs1a32dg4s4vxb57h4a-gtk+3-3.24.52-dev/include/gtk-3.0 -I/nix/store/szp82h3nnkl9ar4sq8b3psdvjy0nq7x7-at-spi2-core-2.60.6-dev/include/atk-1.0 -I/nix/store/83xd689yld0y8lgk0fc06f542yid4yh7-glib-2.88.3-dev/include -I/nix/store/83xd689yld0y8lgk0fc06f542yid4yh7-glib-2.88.3-dev/include/glib-2.0 -I/nix/store/ddqbzpn77xmi900rj1a7wy8b5lbwm4ay-glib-2.88.3/lib/glib-2.0/include -I/nix/store/a76rmqrp6l3w6h9pppfwzb3s6dzi0y4g-zlib-1.3.2-dev/include -I/nix/store/6yifl48z2vd1s5n3p872ilckkwbaq96i-cairo-1.18.4-dev/include/cairo -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include/freetype2 -I/nix/store/jpnd5wfvvva2hp63wl348ldxgl4lk25a-freetype-2.14.3-dev/include -I/nix/store/27jrn36s7jkk6xv6vgi9kq8shkybafp1-libpng-apng-1.6.59-dev/include/libpng16 -I/nix/store/n125vi0r4189nhc5h1gk1rh8qkm5k552-gdk-pixbuf-2.44.8-dev/include/gdk-pixbuf-2.0 -I/nix/store/j8iahyqb07pl4m0hh8hgsabdkzmizf5m-pango-1.57.1-dev/include/pango-1.0 -I/nix/store/skgmcaidl16rg8ivyd5s9206jws0wfy0-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/3i1dsyqvvfiwp9z6prn9y706wxlilvys-gtkmm-3.24.10-dev/include/gtkmm-3.0 -I/nix/store/l6gkhj90zfs51s0y06va6fzf488s2k1m-gtkmm-3.24.10/lib/gtkmm-3.0/include -I/nix/store/3i1dsyqvvfiwp9z6prn9y706wxlilvys-gtkmm-3.24.10-dev/include/gdkmm-3.0 -I/nix/store/l6gkhj90zfs51s0y06va6fzf488s2k1m-gtkmm-3.24.10/lib/gdkmm-3.0/include -I/nix/store/z99d3v9lpb1ayi3n57jrs5k2l97y2mg1-glibmm-2.66.8-dev/include/giomm-2.4 -I/nix/store/3cyzkybx63wqkhlp59svdw26rn8dm24p-glibmm-2.66.8/lib/giomm-2.4/include -I/nix/store/z99d3v9lpb1ayi3n57jrs5k2l97y2mg1-glibmm-2.66.8-dev/include/glibmm-2.4 -I/nix/store/3cyzkybx63wqkhlp59svdw26rn8dm24p-glibmm-2.66.8/lib/glibmm-2.4/include -I/nix/store/k72iha024zxbc8ygy1csf3a2w93fhj6r-libsigc++-2.12.1-dev/include/sigc++-2.0 -I/nix/store/d4l69r5b0znvy0zyzx5v7ihgcb2vzqnn-libsigc++-2.12.1/lib/sigc++-2.0/include -I/nix/store/pp9flhay68xh7pafl6d01ihg8f4k1vjf-atkmm-2.28.5-dev/include/atkmm-1.6 -I/nix/store/2szq638p6jby0smjvyd89rv5xmpk2jmf-atkmm-2.28.5/lib/atkmm-1.6/include -I/nix/store/lb1za31m01gghfpxsf7mhmddaacrnrg5-cairomm-1.14.5-dev/include/cairomm-1.0 -I/nix/store/bv2wcl4h9h8i0cr84ld5raqvi9kk64nw-cairomm-1.14.5/lib/cairomm-1.0/include -I/nix/store/kif7rqgkl8hvv3s1chiv1zddfmws9n4l-pangomm-2.46.4-dev/include/pangomm-1.4 -I/nix/store/zgwpv3f46v8qrnq0bcy62aksqv2cdmv4-pangomm-2.46.4/lib/pangomm-1.4/include -I/nix/store/ysvdkrs0mb3wn66fd2jkf2110r6nycvv-xorgproto-2025.1/include -I/nix/store/50dzchwhxy44zlkqxyas88dhrmbnyvax-libxrandr-1.5.5-dev/include -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -I/nix/store/dkd1br1vq1sza5421my4cb1akab4bfnv-libxv-1.0.13-dev/include -I/nix/store/m2vf7m29gh2dd32fkfbny02px6s95zlq-pulseaudio-17.0-dev/include -I/nix/store/i74mbxc2ypf3f1sd8sm1z1zqnh47d4kq-portaudio-190700_20210406/include -I/nix/store/2i6275l3cc1y4iy7gi6p6v4h51wlr1xs-alsa-lib-1.2.16.1-dev/include -I/nix/store/i7in1qlmkx3mkw0mlf5asz97karhxnfz-minizip-1.3.2/include -MD -MT CMakeFiles/jma.dir/build/source/jma/s9x-jma.cpp.o -MF CMakeFiles/jma.dir/build/source/jma/s9x-jma.cpp.o.d -o CMakeFiles/jma.dir/build/source/jma/s9x-jma.cpp.o -c /build/source/jma/s9x-jma.cpp
In file included from /build/source/gtk/../snes9x.h:43,
                 from /build/source/jma/s9x-jma.cpp:11:
/build/source/gtk/../stream.h:54:14: fatal error: unzip.h: No such file or directory
   54 | #    include &quot;unzip.h&quot;
      |              ^~~~~~~~~
compilation terminated.
[5/226] Building CXX object glslang/OGLCompilersDLL/CMakeFiles/OGLCompiler.dir/InitializeDll.cpp.o
[6/226] Building CXX object CMakeFiles/jma.dir/build/source/jma/7zlzma.cpp.o
[7/226] Building CXX object glslang/glslang/CMakeFiles/GenericCodeGen.dir/GenericCodeGen/Link.cpp.o
[8/226] Building CXX object glslang/glslang/CMakeFiles/GenericCodeGen.dir/GenericCodeGen/CodeGen.cpp.o
[9/226] Building CXX object CMakeFiles/jma.dir/build/source/jma/iiostrm.cpp.o
[10/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cfg.cpp.o
[11/226] Building CXX object glslang/glslang/CMakeFiles/MachineIndependent.dir/cmake_pch.hxx.gch
[12/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cross_parsed_ir.cpp.o
[13/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_parser.cpp.o
[14/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cross.cpp.o
[15/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-glsl.dir/spirv_glsl.cpp.o
ninja: build stopped: subcommand failed.</pre>
