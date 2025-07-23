From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 2.0.0 -> 2.1.0
Date: Wed, 23 Jul 2025 15:10:04 +0000
Message-ID: <426745.c3109050284@nixpkgs.nixlore.dev>
In-Reply-To: <426745@nixpkgs.nixlore.dev>
References: <426745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426745#issuecomment-3109050284
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426745`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16473533832

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 11 packages built:

- apitrace
- cpptrace
- ctypes_sh
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- dwarfs
- elf-dissector
- gearlever
- libdwarf
- libdwarf.dev
- libdwarf.lib
- vengi-tools

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 11 packages built:

- apitrace
- cpptrace
- ctypes_sh
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- dwarfs
- elf-dissector
- gearlever
- libdwarf
- libdwarf.dev
- libdwarf.lib
- vengi-tools

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vengi-tools

  :white_check_mark: 5 packages built:

- cpptrace
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- libdwarf
- libdwarf.dev
- libdwarf.lib

---

Error logs: `x86_64-darwin`

vengi-tools
<pre>ld: warning: dylib (/nix/store/ri3ssysj24cd12wgg245zkxvd0h4siid-sdl2-compat-2.32.56/lib/libSDL2.dylib) was built for newer macOS version (11.3) than being linked (10.15)
ld: warning: dylib (/nix/store/adig4941y6b62ra13bcf105r1g38p0z2-binutils-2.44-lib/lib/libbfd.dylib) was built for newer macOS version (11.3) than being linked (10.15)
ld: warning: dylib (/nix/store/pl45y59iqw903lq258pjfs1mk22q0pgx-libjpeg-turbo-3.1.1/lib/libjpeg.dylib) was built for newer macOS version (11.3) than being linked (10.15)
ld: warning: dylib (/nix/store/6vvllhkkhffwa80iw2q5hqbjwnlpraq2-libpng-apng-1.6.47/lib/libpng.dylib) was built for newer macOS version (11.3) than being linked (10.15)
ld: warning: dylib (/nix/store/72bfhknpvdllw9ll5bd72qqg8pj82km8-zlib-1.3.1/lib/libz.dylib) was built for newer macOS version (11.3) than being linked (10.15)
ld: warning: dylib (/nix/store/89kzni4jld7s603csmvphmvpd18m41ym-libcxx-19.1.7/lib/libc++.dylib) was built for newer macOS version (11.3) than being linked (10.15)
[220/1102] Linking CXX static library Release/lib/libmeshoptimizer.a
[221/1102] Validate color
FAILED: generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/generated/shaders/render/ColorShader.h /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/generated/shaders/render/ColorShader.cpp /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/generated/shaders/render/ColorShaderConstants.h
cd /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/src/modules/render && /nix/store/q20hhbr6wy5d6vz44amvsldl4zva31gm-cmake-3.31.7/bin/cmake -E env APP_HOMEPATH=/tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/shadertool/vengi-shadertool -I /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/modules/render/shaders --shader /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/modules/render/shaders/color --constantstemplate /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /tmp/nix-build-vengi-tools-0.0.38.drv-0/source/build/generated/shaders/render/
Stack trace (most recent call last):
#2    Object "libsystem_platform.dylib", at 0x7ff8024d65ec, in _sigtramp + 28
#1    Object "vengi-shadertool", at 0x10e79657d, in backward::SignalHandling::sig_handler(int, __siginfo*, void*) + 13
#0    Object "vengi-shadertool", at 0x10e796603, in backward::SignalHandling::handleSignal(int, __siginfo*, void*) + 99
Segmentation fault
[222/1102] Linking CXX executable binary_to_compressed_c/vengi-binary_to_compressed_c
ld: warning: dylib (/nix/store/89kzni4jld7s603csmvphmvpd18m41ym-libcxx-19.1.7/lib/libc++.dylib) was built for newer macOS version (11.3) than being linked (10.15)
[223/1102] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/cmake_pch.hxx.pch
[224/1102] Building CXX object src/modules/palette/CMakeFiles/palette.dir/Palette.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- cpptrace
- dwarfdump (dwarfdump.bin, dwarfdump.dev, dwarfdump.lib, libdwarf.bin)
- libdwarf
- libdwarf.dev
- libdwarf.lib
- vengi-tools
