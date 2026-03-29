From: "cursedUs64-git" <cursedUs64-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rmg
Date: Sun, 29 Mar 2026 15:23:48 +0000
Message-ID: <504723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504723
X-GitHub-Login: cursedUs64-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

* Try to build rmg package
*  Some objects don't compile, resulting in build failure.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324325106

### Relevant log output
```console
Using udevCheckHook
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/slrarhy29hmawrcx6s0kdkxjlz44sp95-source
source root is source
unpackPhase completed in 1 minutes 28 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/share/doc/RMG -DCMAKE_INSTALL_INFODIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8/lib -DCMAKE_STRIP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/iprs24lswzhjqmryyd6ipi7b2qmy464h-rmg-0.8.8 -DPORTABLE_INSTALL:BOOL=FALSE -DNO_RUST:BOOL=TRUE -DUSE_ANGRYLION:BOOL=FALSE -DDISCORD_RPC:BOOL=FALSE
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Found PkgConfig: /nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'minizip'
--   Found minizip, version 1.3.2
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/axr5s1q5jmjsw3f2754xdm6q6rmyy12w-vulkan-headers-1.4.341.0/include
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Checking for module 'speexdsp'
--   Found speexdsp, version 1.2.1
-- Checking for module 'samplerate'
--   Found samplerate, version 0.2.2
-- Checking for module 'libusb-1.0'
--   Found libusb-1.0, version 1.0.29
-- Configuring done (38.7s)
-- Generating done (2.2s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    DISCORD_RPC
    NO_RUST

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 41 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[  1%] [32mBuilding C object Source/3rdParty/CMakeFiles/SDL3_net.dir/SDL_net/src/SDL_net.c.o[0m
[  2%] [1m[34mCreating directories for 'mupen64plus-rsp-parallel'[0m
[  2%] [1m[34mCreating directories for 'mupen64plus-rsp-cxd4'[0m
[  3%] [1m[34mCreating directories for 'mupen64plus-rsp-hle'[0m
[  3%] [1m[34mNo download step for 'mupen64plus-rsp-parallel'[0m
[  4%] [1m[34mNo download step for 'mupen64plus-rsp-cxd4'[0m
[  5%] [1m[34mNo download step for 'mupen64plus-rsp-hle'[0m
[  5%] [1m[34mNo update step for 'mupen64plus-rsp-parallel'[0m
[  5%] [1m[34mNo update step for 'mupen64plus-rsp-hle'[0m
[  6%] [1m[34mNo update step for 'mupen64plus-rsp-cxd4'[0m
[  7%] [1m[34mNo patch step for 'mupen64plus-rsp-parallel'[0m
[  7%] [1m[34mNo patch step for 'mupen64plus-rsp-cxd4'[0m
[  8%] [1m[34mNo patch step for 'mupen64plus-rsp-hle'[0m
[  8%] [1m[34mPerforming configure step for 'mupen64plus-rsp-parallel'[0m
[  8%] [1m[34mNo configure step for 'mupen64plus-rsp-cxd4'[0m
[  8%] [1m[34mNo configure step for 'mupen64plus-rsp-hle'[0m
[  8%] [1m[34mPerforming build step for 'mupen64plus-rsp-cxd4'[0m
[  9%] [1m[34mPerforming build step for 'mupen64plus-rsp-hle'[0m
    CC  _obj/su.o
    CC  _obj/alist.o
    CC  _obj/alist_audio.o
-- The CXX compiler identification is GNU 15.2.0
    CC  _obj/alist_naudio.o
-- The C compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
    CC  _obj/alist_nead.o
    CC  _obj/audio.o
    CC  _obj/cicx105.o
    CC  _obj/hle.o
    CC  _obj/hvqm.o
    CC  _obj/jpeg.o
    CC  _obj/vu/add.o
    CC  _obj/memory.o
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
    CC  _obj/mp3.o
    CC  _obj/vu/divide.o
[  9%] [1m[32mLinking C static library libSDL3_net.a[0m
[  9%] Built target SDL3_net
    CC  _obj/vu/logical.o
    CC  _obj/musyx.o
[  9%] [1m[34mCreating directories for 'mupen64plus-input-raphnetraw'[0m
    CC  _obj/vu/multiply.o
[  9%] [1m[34mNo download step for 'mupen64plus-input-raphnetraw'[0m
[  9%] [1m[34mNo update step for 'mupen64plus-input-raphnetraw'[0m
[ 10%] [1m[34mNo patch step for 'mupen64plus-input-raphnetraw'[0m
[ 11%] [1m[34mNo configure step for 'mupen64plus-input-raphnetraw'[0m
[ 11%] [1m[34mPerforming build step for 'mupen64plus-input-raphnetraw'[0m
    CC  _obj/re2.o
    CC  _obj/vu/select.o
    CC  _obj/plugin_front.o
-- Detecting C compiler ABI info
    CC  _obj/plugin.o
    CC  _obj/vu/vu.o
    CC  _obj/osal_dynamiclib_unix.o
    CC  _obj/module.o
    LD  mupen64plus-rsp-hle.so
    CC  _obj/plugin_back.o
    CC  _obj/osal_dynamiclib_unix.o
[01m[K/build/source/Source/3rdParty/mupen64plus-input-raphnetraw/src/plugin_back.c:[m[K In function '[01m[Kpb_performIo[m[K':
[01m[K/build/source/Source/3rdParty/mupen64plus-input-raphnetraw/src/plugin_back.c:304:13:[m[K [01;35m[Kwarning: [m[Kunused variable '[01m[Kop_was_extio[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable]8;;[m[K]
  304 |         int [01;35m[Kop_was_extio[m[K[MAX_OPS] = { };
      |             [01;35m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/Source/3rdParty/mupen64plus-input-raphnetraw/src/plugin_back.c:[m[K At top level:
[01m[K/build/source/Source/3rdParty/mupen64plus-input-raphnetraw/src/plugin_back.c:231:13:[m[K [01;35m[Kwarning: [m[K'[01m[Ktiming[m[K' defined but not used [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function]8;;[m[K]
  231 | static void [01;35m[Ktiming[m[K(int start, const char *label)
      |             [01;35m[K^~~~~~[m[K
    CC  _obj/gcn64lib.o
-- Detecting C compiler ABI info - done
    LD  mupen64plus-rsp-cxd4.so
    CC  _obj/gcn64.o
    CC  _obj/hexdump.o
    CC  _obj/osal_dynamiclib_unix.o
-- Check for working C compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
    LD  mupen64plus-input-raphnetraw.so
[ 12%] [1m[34mNo install step for 'mupen64plus-input-raphnetraw'[0m
[ 12%] [1m[34mNo install step for 'mupen64plus-rsp-cxd4'[0m
[ 13%] [1m[34mCompleted 'mupen64plus-input-raphnetraw'[0m
[ 14%] [1m[34mCompleted 'mupen64plus-rsp-cxd4'[0m
[ 14%] Built target mupen64plus-input-raphnetraw
[ 14%] Built target mupen64plus-rsp-cxd4
[ 15%] [1m[34mCreating directories for 'mupen64plus-video-parallel'[0m
[ 16%] [1m[34mCreating directories for 'mupen64plus-video-GLideN64'[0m
[ 17%] [1m[34mNo download step for 'mupen64plus-video-parallel'[0m
[ 17%] [1m[34mNo download step for 'mupen64plus-video-GLideN64'[0m
[ 18%] [1m[34mNo update step for 'mupen64plus-video-GLideN64'[0m
[ 19%] [1m[34mNo update step for 'mupen64plus-video-parallel'[0m
[ 19%] [1m[34mNo patch step for 'mupen64plus-video-GLideN64'[0m
[ 19%] [1m[34mNo patch step for 'mupen64plus-video-parallel'[0m
[ 20%] [1m[34mPerforming configure step for 'mupen64plus-video-GLideN64'[0m
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
Hint: The project() command has not yet been called.  It sets up system-specific search paths.
[ 20%] [1m[34mPerforming configure step for 'mupen64plus-video-parallel'[0m
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- The C compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
-- The CXX compiler identification is GNU 15.2.0
[ 20%] [1m[34mNo install step for 'mupen64plus-rsp-hle'[0m
-- Detecting C compiler ABI info
[ 20%] [1m[34mCompleted 'mupen64plus-rsp-hle'[0m
[ 20%] Built target mupen64plus-rsp-hle
[ 20%] [32mBuilding CXX object Source/3rdParty/CMakeFiles/imgui.dir/imgui/imgui_draw.cpp.o[0m
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info - done
[0mInterprocedural optimizations enabled[0m
-- Configuring done (10.5s)
-- Generating done (0.0s)
-- Build files have been written to: /build/source/build/Source/3rdParty/mupen64plus-rsp-parallel
[ 20%] [1m[34mPerforming build step for 'mupen64plus-rsp-parallel'[0m
[  5%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_disasm.c.o[0m
[ 10%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_memory.c.o[0m
-- Check for working C compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[ 15%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_names.c.o[0m
[ 21%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_note.c.o[0m
[ 26%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_print.c.o[0m
[ 31%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/jit_size.c.o[0m
[ 36%] [32mBuilding C object CMakeFiles/lightning.dir/lightning/lib/lightning.c.o[0m
-- Detecting CXX compiler ABI info
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting CXX compiler ABI info - done
-- Check for working C compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[ 42%] [1m[32mLinking C static library liblightning.a[0m
[ 42%] Built target lightning
[ 47%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/parallel.cpp.o[0m
[ 21%] [32mBuilding CXX object Source/3rdParty/CMakeFiles/imgui.dir/imgui/imgui_tables.cpp.o[0m
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
[ 52%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp/vfunctions.cpp.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp_jit.cpp.o[0m
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
[0mInterprocedural optimizations enabled[0m
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Found OpenGL: /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/axr5s1q5jmjsw3f2754xdm6q6rmyy12w-vulkan-headers-1.4.341.0/include
[ 21%] [32mBuilding CXX object Source/3rdParty/CMakeFiles/imgui.dir/imgui/imgui_widgets.cpp.o[0m
In file included from [01m[K/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/unistd.h:226[m[K,
                 from [01m[K/build/source/Source/3rdParty/mupen64plus-rsp-parallel/lightning/include/lightning.h:23[m[K,
                 from [01m[K/build/source/Source/3rdParty/mupen64plus-rsp-parallel/rsp_jit.hpp:17[m[K,
                 from [01m[K/build/source/Source/3rdParty/mupen64plus-rsp-parallel/rsp_jit.cpp:1[m[K:
[01m[K/build/source/Source/3rdParty/mupen64plus-rsp-parallel/rsp_jit.cpp:[m[K In member function '[01m[Kint RSP::JIT::CPU::[01;32m[Kenter[m[K(uint32_t)[m[K':
[01m[K/build/source/Source/3rdParty/mupen64plus-rsp-parallel/rsp_jit.cpp:475:32:[m[K [01;35m[Kwarning: [m[K'[01m[Koffsetof[m[K' within non-standard-layout type '[01m[KRSP::JIT::CPU[m[K' is conditionally-supported [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Winvalid-offsetof-Winvalid-offsetof]8;;[m[K]
  475 |         static_assert(offsetof([01;35m[KC[m[KPU, state) == 0, "CPU state must lie on first byte.");
      |                                [01;35m[K^[m[K
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/axr5s1q5jmjsw3f2754xdm6q6rmyy12w-vulkan-headers-1.4.341.0/include
[ 63%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/jit_allocator.cpp.o[0m
-- Found ZLIB: /nix/store/2kdz3m7ic8w226pcvkz1dlg169v91p6a-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Performing Test HAVE_STDATOMIC
-- Found PNG: /nix/store/9xii8xdn324c3nh0y1l9j2y8l6px72ld-libpng-apng-1.6.55/lib/libpng.so (found version "1.6.55")
-- Found Freetype: /nix/store/ldyiyphqy3imqjj3n6h6vvrb7amdj1fa-freetype-2.13.3/lib/libfreetype.so (found version "2.13.3")
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Configuring done (10.1s)
-- Generating done (0.0s)
-- Build files have been written to: /build/source/build/Source/3rdParty/mupen64plus-video-parallel
[ 22%] [1m[34mPerforming build step for 'mupen64plus-video-parallel'[0m
[  0%] Built target mupen64plus-video-parallel_autogen_timestamp_deps
[  2%] [1m[34mAutomatic MOC and UIC for target mupen64plus-video-parallel[0m
[ 68%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp_disasm.cpp.o[0m
[ 73%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp/ls.cpp.o[0m
[ 23%] [32mBuilding CXX object Source/3rdParty/CMakeFiles/imgui.dir/imgui/imgui.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp/reciprocal.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp/cp0.cpp.o[0m
[ 89%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/rsp/cp2.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/mupen64plus-rsp-parallel.dir/arch/simd/rsp/rsp_core.cpp.o[0m
[100%] [1m[32mLinking CXX shared library mupen64plus-rsp-parallel.so[0m
[0mInterprocedural optimizations enabled[0m
-- Configuring done (13.4s)
-- Generating done (0.3s)
-- Build files have been written to: /build/source/build/Source/3rdParty/mupen64plus-video-GLideN64
[ 23%] [1m[34mPerforming build step for 'mupen64plus-video-GLideN64'[0m
[  0%] Built target osal_autogen_timestamp_deps
[  1%] [1m[34mAutomatic MOC and UIC for target osal[0m
[  2%] Built target mupen64plus-video-parallel_autogen
[  4%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/mupen64plus-video-parallel_autogen/mocs_compilation.cpp.o[0m
[  1%] Built target osal_autogen
[  2%] [32mBuilding CXX object osal/CMakeFiles/osal.dir/osal_autogen/mocs_compilation.cpp.o[0m
[  3%] [32mBuilding C object osal/CMakeFiles/osal.dir/osal_files_unix.c.o[0m
[  3%] [32mBuilding C object osal/CMakeFiles/osal.dir/osal_keys_linux.c.o[0m
[ 23%] [32mBuilding CXX object Source/3rdParty/CMakeFiles/imgui.dir/imgui/backends/imgui_impl_opengl3.cpp.o[0m
[ 24%] [1m[32mLinking CXX static library libimgui.a[0m
[  4%] [1m[32mLinking CXX static library libosal.a[0m
[ 24%] Built target imgui
[  6%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel-rdp/command_ring.cpp.o[0m
[  4%] Built target osal
[  4%] Built target GLideNHQ_autogen_timestamp_deps
[  4%] [1m[34mAutomatic MOC and UIC for target GLideNHQ[0m
[  4%] Built target GLideNHQ_autogen
[  5%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/GLideNHQ_autogen/mocs_compilation.cpp.o[0m
[  5%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TextureFilters.cpp.o[0m
[100%] Built target mupen64plus-rsp-parallel
[ 25%] [1m[34mNo install step for 'mupen64plus-rsp-parallel'[0m
[ 26%] [1m[34mCompleted 'mupen64plus-rsp-parallel'[0m
[ 26%] Built target mupen64plus-rsp-parallel
[  6%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TextureFilters_2xsai.cpp.o[0m
[  7%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TextureFilters_hq2x.cpp.o[0m
[ 27%] [1m[34mCreating directories for 'SDL_GameControllerDB'[0m
[ 28%] [1m[34mNo download step for 'SDL_GameControllerDB'[0m
[ 29%] [1m[34mNo update step for 'SDL_GameControllerDB'[0m
[ 29%] [1m[34mNo patch step for 'SDL_GameControllerDB'[0m
[ 29%] [1m[34mPerforming configure step for 'SDL_GameControllerDB'[0m
[ 29%] [1m[34mPerforming build step for 'SDL_GameControllerDB'[0m
[ 29%] [1m[34mNo install step for 'SDL_GameControllerDB'[0m
[ 30%] [1m[34mCompleted 'SDL_GameControllerDB'[0m
[  8%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel-rdp/rdp_device.cpp.o[0m
[ 30%] Built target SDL_GameControllerDB
[ 10%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel-rdp/rdp_dump_write.cpp.o[0m
[  7%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TextureFilters_hq4x.cpp.o[0m
[ 30%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Bcj2.c.o[0m
[ 30%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Bra.c.o[0m
[ 31%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Bra86.c.o[0m
[ 31%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/BraIA64.c.o[0m
[ 32%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/CpuArch.c.o[0m
[ 32%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Delta.c.o[0m
[ 33%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Lzma2Dec.c.o[0m
[ 33%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/LzmaDec.c.o[0m
[ 34%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Ppmd7.c.o[0m
[ 34%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Ppmd7Dec.c.o[0m
[ 35%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zCrc.c.o[0m
[ 35%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zCrcOpt.c.o[0m
[ 36%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Sha256.c.o[0m
[ 36%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/Sha256Opt.c.o[0m
[ 13%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel-rdp/rdp_renderer.cpp.o[0m
[ 36%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zAlloc.c.o[0m
[ 37%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zArcIn.c.o[0m
[ 37%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zBuf.c.o[0m
[ 38%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zBuf2.c.o[0m
[ 38%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zDec.c.o[0m
[ 39%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zFile.c.o[0m
[ 39%] [32mBuilding C object Source/3rdParty/lzma/CMakeFiles/lzma.dir/7zStream.c.o[0m
[ 40%] [1m[32mLinking C static library liblzma.a[0m
[ 40%] Built target lzma
[  8%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TextureFilters_xbrz.cpp.o[0m
[ 15%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel-rdp/video_interface.cpp.o[0m
[ 17%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/buffer.cpp.o[0m
[ 40%] [1m[34mCreating directories for 'mupen64plus-core'[0m
[ 41%] [1m[34mNo download step for 'mupen64plus-core'[0m
[ 41%] [1m[34mNo update step for 'mupen64plus-core'[0m
[ 42%] [1m[34mNo patch step for 'mupen64plus-core'[0m
[ 42%] [1m[34mNo configure step for 'mupen64plus-core'[0m
[ 43%] [1m[34mPerforming build step for 'mupen64plus-core'[0m
    CC  _obj/api/callbacks.o
[ 19%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/buffer_pool.cpp.o[0m
    CC  _obj/api/common.o
    CC  _obj/api/config.o
[ 43%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/m64p/Api.cpp.o[0m
    CC  _obj/api/debugger.o
[ 21%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/command_buffer.cpp.o[0m
[ 44%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/m64p/CoreApi.cpp.o[0m
    CC  _obj/api/frontend.o
[ 44%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/m64p/ConfigApi.cpp.o[0m
    CC  _obj/api/vidext.o
[ 23%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/command_pool.cpp.o[0m
[ 45%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/m64p/PluginApi.cpp.o[0m
    CC  _obj/backends/api/video_capture_backend.o
    CC  _obj/backends/plugins_compat/audio_plugin_compat.o
    CC  _obj/backends/plugins_compat/input_plugin_compat.o
[ 45%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/CachedRomHeaderAndSettings.cpp.o[0m
[ 26%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/context.cpp.o[0m
    CC  _obj/backends/clock_ctime_plus_delta.o
    CC  _obj/backends/dummy_video_capture.o
[  9%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxCache.cpp.o[0m
    CC  _obj/backends/file_storage.o
    CC  _obj/device/cart/cart.o
[ 46%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/ConvertStringEncoding.cpp.o[0m
[ 28%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/cookie.cpp.o[0m
    CC  _obj/device/cart/af_rtc.o
    CC  _obj/device/cart/cart_rom.o
[ 46%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/SpeedLimiter.cpp.o[0m
[  9%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxDbg.cpp.o[0m
    CC  _obj/device/cart/eeprom.o
[ 10%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxFilter.cpp.o[0m
    CC  _obj/device/cart/flashram.o
[ 30%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/descriptor_set.cpp.o[0m
[ 46%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/SpeedFactor.cpp.o[0m
    CC  _obj/device/cart/is_viewer.o
[ 11%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxFilterExport.cpp.o[0m
[ 47%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/RomSettings.cpp.o[0m
    CC  _obj/device/cart/sram.o
[ 32%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/device.cpp.o[0m
[ 11%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxHiResLoader.cpp.o[0m
    CC  _obj/device/controllers/game_controller.o
    CC  _obj/device/controllers/vru_controller.o
[ 47%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Directories.cpp.o[0m
    CC  _obj/device/controllers/paks/biopak.o
    CC  _obj/device/controllers/paks/mempak.o
[ 12%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxHiResCache.cpp.o[0m
    CC  _obj/device/controllers/paks/rumblepak.o
    CC  _obj/device/controllers/paks/transferpak.o
    CC  _obj/device/dd/dd_controller.o
[ 48%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/MediaLoader.cpp.o[0m
[ 13%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxHiResNoCache.cpp.o[0m
    CC  _obj/device/dd/disk.o
[ 48%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Screenshot.cpp.o[0m
[ 13%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxImage.cpp.o[0m
    CC  _obj/device/device.o
[ 49%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/RomHeader.cpp.o[0m
[ 14%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxQuantize.cpp.o[0m
    CC  _obj/device/gb/gb_cart.o
    CC  _obj/device/gb/mbc3_rtc.o
    CC  _obj/device/gb/m64282fp.o
[ 49%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Emulation.cpp.o[0m
    CC  _obj/device/memory/memory.o
[ 15%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxReSample.cpp.o[0m
[ 34%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/event_manager.cpp.o[0m
    CC  _obj/device/pif/bootrom_hle.o
[ 50%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/SaveState.cpp.o[0m
[ 15%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxTexCache.cpp.o[0m
    CC  _obj/device/pif/cic.o
    CC  _obj/device/pif/n64_cic_nus_6105.o
    CC  _obj/device/pif/pif.o
[ 16%] [32mBuilding CXX object GLideNHQ/CMakeFiles/GLideNHQ.dir/TxUtil.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/fence.cpp.o[0m
[ 50%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Callback.cpp.o[0m
    CC  _obj/device/r4300/cached_interp.o
[ 17%] [1m[32mLinking CXX static library libGLideNHQ.a[0m
[ 51%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Settings.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/fence_manager.cpp.o[0m
[ 17%] Built target GLideNHQ
[ 17%] Built target mupen64plus-video-GLideN64_autogen_timestamp_deps
[ 18%] [1m[34mAutomatic MOC and UIC for target mupen64plus-video-GLideN64[0m
    CC  _obj/device/r4300/cp0.o
[ 18%] Built target mupen64plus-video-GLideN64_autogen
[ 19%] [1m[34mGenerate version[0m
current revision ""
last build revision 
[ 19%] [1m[34mAutomatic RCC for GLideNUI/icon.qrc[0m
[ 20%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/mupen64plus-video-GLideN64_autogen/mocs_compilation.cpp.o[0m
    CC  _obj/device/r4300/cp1.o
[ 41%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/image.cpp.o[0m
    CC  _obj/device/r4300/cp2.o
    CC  _obj/device/r4300/idec.o
[ 43%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/indirect_layout.cpp.o[0m
[ 51%] [32mBuilding CXX object Source/RMG-Core/CMakeFiles/RMG-Core.dir/Archive.cpp.o[0m
    CC  _obj/device/r4300/interrupt.o
[01m[K/build/source/Source/RMG-Core/Archive.cpp:31:10:[m[K [01;31m[Kfatal error: [m[Kunzip.h: No such file or directory
   31 | #include [01;31m[K<unzip.h>[m[K
      |          [01;31m[K^~~~~~~~~[m[K
compilation terminated.
make[2]: *** [Source/RMG-Core/CMakeFiles/RMG-Core.dir/build.make:317: Source/RMG-Core/CMakeFiles/RMG-Core.dir/Archive.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:654: Source/RMG-Core/CMakeFiles/RMG-Core.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 21%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/3DMath.cpp.o[0m
    CC  _obj/device/r4300/pure_interp.o
[ 21%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Combiner.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/memory_allocator.cpp.o[0m
[ 22%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/CombinerKey.cpp.o[0m
    CC  _obj/device/r4300/r4300_core.o
[ 23%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/CommonPluginAPI.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/pipeline_event.cpp.o[0m
[ 23%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Config.cpp.o[0m
[ 24%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/convert.cpp.o[0m
[ 25%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/CRC32.cpp.o[0m
[ 25%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DebugDump.cpp.o[0m
    CC  _obj/device/r4300/tlb.o
[ 50%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/query_pool.cpp.o[0m
[ 26%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Debugger.cpp.o[0m
    CC  _obj/device/rcp/ai/ai_controller.o
    CC  _obj/device/rcp/mi/mi_controller.o
[ 52%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/render_pass.cpp.o[0m
    CC  _obj/device/rcp/pi/pi_controller.o
[ 27%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DepthBuffer.cpp.o[0m
[ 27%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DisplayWindow.cpp.o[0m
    CC  _obj/device/rcp/rdp/fb.o
[ 54%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/sampler.cpp.o[0m
    CC  _obj/device/rcp/rdp/rdp_core.o
[ 28%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DisplayLoadProgress.cpp.o[0m
    CC  _obj/device/rcp/ri/ri_controller.o
[ 29%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/FrameBuffer.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/semaphore.cpp.o[0m
    CC  _obj/device/rcp/rsp/rsp_core.o
[ 29%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/FrameBufferInfo.cpp.o[0m
    CC  _obj/device/rcp/si/si_controller.o
[ 30%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GBI.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/semaphore_manager.cpp.o[0m
    CC  _obj/device/rcp/vi/vi_controller.o
[ 30%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/gDP.cpp.o[0m
    CC  _obj/device/rdram/rdram.o
[ 60%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/shader.cpp.o[0m
    CC  _obj/main/main.o
[ 31%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideN64.cpp.o[0m
    CC  _obj/main/util.o
[ 32%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GraphicsDrawer.cpp.o[0m
[ 32%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/gSP.cpp.o[0m
    CC  _obj/main/cheat.o
[ 63%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/wsi.cpp.o[0m
    CC  _obj/main/eventloop.o
[ 65%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/vulkan/texture/texture_format.cpp.o[0m
[ 33%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Log.cpp.o[0m
    CC  _obj/main/rom.o
[ 34%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/N64.cpp.o[0m
[ 34%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/PaletteTexture.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/arena_allocator.cpp.o[0m
    CC  _obj/main/savestates.o
[ 35%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Performance.cpp.o[0m
[01m[K/build/source/Source/3rdParty/mupen64plus-core/src/main/savestates.c:39:10:[m[K [01;31m[Kfatal error: [m[Kunzip.h: No such file or directory
   39 | #include [01;31m[K<unzip.h>[m[K
      |          [01;31m[K^~~~~~~~~[m[K
compilation terminated.
make[3]: *** [/build/source/Source/3rdParty/mupen64plus-core/projects/unix/Makefile:880: _obj/main/savestates.o] Error 1
make[2]: *** [Source/3rdParty/CMakeFiles/mupen64plus-core.dir/build.make:86: Source/3rdParty/mupen64plus-core-prefix/src/mupen64plus-core-stamp/mupen64plus-core-build] Error 2
make[1]: *** [CMakeFiles/Makefile2:334: Source/3rdParty/CMakeFiles/mupen64plus-core.dir/all] Error 2
[ 69%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/logging.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/PostProcessor.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/thread_id.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/RDP.cpp.o[0m
[ 73%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/aligned_alloc.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/timer.cpp.o[0m
[ 37%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/RSP.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/timeline_trace_file.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/environment.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/util/thread_name.cpp.o[0m
[ 38%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/RSP_LoadMatrix.cpp.o[0m
[ 84%] [32mBuilding C object CMakeFiles/mupen64plus-video-parallel.dir/volk/volk.c.o[0m
[ 38%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/SoftwareRender.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/TexrectDrawer.cpp.o[0m
[ 40%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/TextDrawer.cpp.o[0m
[ 86%] [32mBuilding C object CMakeFiles/mupen64plus-video-parallel.dir/screen.c.o[0m
[ 89%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/gfx_m64p.cpp.o[0m
[ 40%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/TextureFilterHandler.cpp.o[0m
[ 91%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/parallel_imp.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/wsi_platform.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Textures.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/VI.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/ZlutTexture.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-parallel.dir/UserInterface/MainDialog.cpp.o[0m
[ 43%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/BufferCopy/BlueNoiseTexture.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/BufferCopy/ColorBufferToRDRAM.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/BufferCopy/DepthBufferToRDRAM.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/BufferCopy/RDRAMtoColorBuffer.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DepthBufferRender/ClipPolygon.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/DepthBufferRender/DepthBufferRender.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/common/CommonAPIImpl_common.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/Context.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/ColorBufferReader.cpp.o[0m
[ 49%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/CombinerProgram.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/ObjectHandle.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLFunctions.cpp.o[0m
[ 97%] [1m[32mLinking CXX shared library mupen64plus-video-parallel.so[0m
[ 51%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/ThreadedOpenGl/opengl_Command.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/ThreadedOpenGl/opengl_ObjectPool.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/ThreadedOpenGl/opengl_Wrapper.cpp.o[0m
[ 53%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/ThreadedOpenGl/opengl_WrappedFunctions.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/ThreadedOpenGl/RingBufferPool.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_Attributes.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_BufferedDrawer.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_BufferManipulationObjectFactory.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_CachedFunctions.cpp.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_ColorBufferReaderWithBufferStorage.cpp.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_ColorBufferReaderWithPixelBuffer.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_ColorBufferReaderWithReadPixels.cpp.o[0m
[100%] Built target mupen64plus-video-parallel
[ 51%] [1m[34mNo install step for 'mupen64plus-video-parallel'[0m
[ 51%] [1m[34mCompleted 'mupen64plus-video-parallel'[0m
[ 51%] Built target mupen64plus-video-parallel
[ 59%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_ContextImpl.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_GLInfo.cpp.o[0m
[ 60%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_Parameters.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_TextureManipulationObjectFactory.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_UnbufferedDrawer.cpp.o[0m
[ 62%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/opengl_Utils.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerInputs.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramBuilder.cpp.o[0m
[ 64%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramBuilderCommon.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramBuilderAccurate.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramBuilderFast.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramImpl.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramUniformFactory.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramUniformFactoryCommon.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramUniformFactoryAccurate.cpp.o[0m
[ 69%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_CombinerProgramUniformFactoryFast.cpp.o[0m
[ 69%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_FXAA.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_ShaderStorage.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_SpecialShadersFactory.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/GLSL/glsl_Utils.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3D.cpp.o[0m
[ 73%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DBETA.cpp.o[0m
[ 73%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DDKR.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX.cpp.o[0m
[ 75%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX095.cpp.o[0m
[ 75%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DAM.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX2.cpp.o[0m
[ 77%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX3.cpp.o[0m
[ 77%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX2ACCLAIM.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DEX2CBFD.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DZEX2.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DFLX2.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DGOLDEN.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DTEXA.cpp.o[0m
[ 81%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DPD.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F3DSETA.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F5Indi_Naboo.cpp.o[0m
[ 83%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/F5Rogue.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/L3D.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/L3DEX2.cpp.o[0m
[ 85%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/L3DEX.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/S2DEX2.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/S2DEX.cpp.o[0m
[ 87%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/T3DUX.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/Turbo3D.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/ZSort.cpp.o[0m
[ 89%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/uCodes/ZSortBOSS.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/MupenPlusPluginAPI.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/mupenplus/CommonAPIImpl_mupenplus.cpp.o[0m
[ 91%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/mupenplus/MemoryStatus_mupenplus.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/mupenplus/MupenPlusAPIImpl.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/Graphics/OpenGLContext/mupen64plus/mupen64plus_DisplayWindow.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/AboutDialog.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/ConfigDialog.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/Config_GLideNUI.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/GLideNUI.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/Settings.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/QtKeyToHID.cpp.o[0m
[ 97%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/HIDKeyToName.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/GLideNUI/fullscreenresolutions_mupen64plus.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/mupen64plus-video-GLideN64.dir/mupen64plus-video-GLideN64_autogen/YKYJZIQVSW/qrc_icon.cpp.o[0m
[ 99%] [1m[32mLinking CXX shared library plugin/Release/mupen64plus-video-GLideN64.so[0m
[100%] Built target mupen64plus-video-GLideN64
[ 51%] [1m[34mNo install step for 'mupen64plus-video-GLideN64'[0m
[ 52%] [1m[34mCompleted 'mupen64plus-video-GLideN64'[0m
[ 52%] Built target mupen64plus-video-GLideN64
make: *** [Makefile:136: all] Error 2
```
### Additional context

unzip.h is missing. So, RMG fails to compile since some objects require it.

Also, I have been trying to update my system as it has been a month since i last upgraded it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

(no maintainers)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504723
