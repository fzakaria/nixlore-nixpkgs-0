From: "artur9010" <artur9010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chiaki-ng
Date: Thu, 08 Jan 2026 16:22:46 +0000
Message-ID: <478119.c3724641700@nixpkgs.nixlore.dev>
In-Reply-To: <478119@nixpkgs.nixlore.dev>
References: <478119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478119#issuecomment-3724641700
X-GitHub-Login: artur9010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full build log, sorry first issue 😅
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qy8gp1ywl43ah2hbsffcmniiah1fmn1l-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2vsia1pbd1i151mm6y3sijmyvfk7zcvb-fe5bfd87998c7ca67ade76436e31ab9924000c8b.patch
patching file gui/CMakeLists.txt
Hunk #2 succeeded at 156 (offset -2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/share/doc/chiaki -DCMAKE_INSTALL_INFODIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9/lib -DCMAKE_STRIP=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7swx7jvj6xfhbmj265gvdaky1zayns5l-chiaki-ng-1.9.9 -Wno-dev -DCHIAKI_USE_SYSTEM_CURL:STRING=true -DPROTOC_EXE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc -DPROTOC_EXE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/ip71anq0iybvic2d1skxk44p3vhz1zk5-protobuf-32.1/bin/protoc
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/hxn2qrz1zmk5q01wsb7n3d58brzrsizb-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libplacebo'
--   Found libplacebo, version 7.351.0
-- Found CURL: /nix/store/pnb92r8qi7rqa5mb0wskcwy5yhg71c30-curl-8.17.0/lib/libcurl.so (found version "8.17.0") found components: HTTP HTTPS WS WSS
-- Checking for one of the modules 'speexdsp'
-- Checking for module 'speexdsp'
--   Found speexdsp, version 1.2.1
-- Speex DSP found echo cancelling and noise suppression enabled
-- Found PythonInterp: /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3 (found suitable version "3.13.11", minimum required is "3")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/x4sc437gdbhrfbm4b0hja9lfv38njvi1-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/3mxwvjpsqvaairm8b7j495znp6l04j51-vulkan-headers-1.4.335.0/include
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Steam shortcut enabled
-- Checking for module 'libavutil'
--   Found libavutil, version 60.8.100
-- Checking for module 'libswresample'
--   Found libswresample, version 6.1.100
-- Checking for module 'libswscale'
--   Found libswscale, version 9.1.100
-- Checking for module 'libavcodec'
--   Found libavcodec, version 62.11.100
-- Checking for module 'libavformat'
--   Found libavformat, version 62.3.100
-- Found FFMPEG: avcodec;avutil;avformat (found version "60.8.100") found components: avcodec avutil avformat
-- FFMPEG Decoder enabled
-- Could NOT find ILClient (missing: ILClient_libbcm_host_LIBRARY ILClient_libvcilcs_LIBRARY ILClient_libvchiq_arm_LIBRARY ILClient_libvcos_LIBRARY ILClient_INCLUDE_DIR ILClient_SOURCE_DIR) 
-- Pi Decoder disabled
-- Found Opus: /nix/store/gm97p7wl4w3x5fdljyjpvjsjk7m5lfij-libopus-1.5.2-dev/include
-- Checking for one of the modules 'json-c'
-- Checking for one of the modules 'miniupnpc'
-- Found OpenSSL: /nix/store/rfm5m2l26lqkskcvxn5bm5xqh6c8wqr5-openssl-3.6.0/lib/libcrypto.so (found version "3.6.0")
-- Checking for one of the modules 'fftw3'
-- Found HIDAPI: /nix/store/6f70nscf0s4x5hn28ffl1rw22dmgk3hr-hidapi-0.15.0/include/hidapi  found components: hidraw
-- Steamdeck native gyro and haptics enabled
-- Found SDL2: /nix/store/cfwx1b2qni2qc6zk3f5ssj1l88vf9y1x-sdl2-compat-2.32.60-dev/lib/cmake/SDL2/SDL2Config.cmake (found version "2.32.60")
-- SDL version 2.32.60 is >= 2.0.14, disabling Setsu
-- Setsu disabled
-- Found XKB: /nix/store/91mg839gbvgz1svzlh1jvz0pqvx7ylwh-libxkbcommon-1.11.0/lib/libxkbcommon.so (found suitable version "1.11.0", minimum required is "0.9.0")
[33mCMake Warning at /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:334 (message):
  This project is using headers of the GuiPrivate module and will therefore
  be tied to this specific Qt module build version.  Running this project
  against other versions of the Qt modules may crash at any arbitrary point.
  This is not a bug, but a result of using Qt internals.  You have been
  warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/cmake/Qt6GuiPrivate/Qt6GuiPrivateConfig.cmake:48 (_qt_internal_show_private_module_warning)
  /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/cmake/Qt6/Qt6Config.cmake:237 (find_package)
  gui/CMakeLists.txt:12 (find_package)

[0m
-- Configuring done (15.8s)
-- Generating done (1.3s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[  1%] [1m[34mGenerating takion.pb[0m
[  2%] [32mBuilding C object steamdeck_native/CMakeFiles/sdeck.dir/src/sdeck.c.o[0m
[  2%] Built target placebo-libav-impl_autogen_timestamp_deps
[  2%] Built target cpp-steam-tools_autogen_timestamp_deps
[  2%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_wgen.c.o[0m
[  3%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w64.c.o[0m
[  3%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w32.c.o[0m
[  4%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf.c.o[0m
[  5%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w8.c.o[0m
[  6%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w4.c.o[0m
[  7%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w16.c.o[0m
[  8%] [32mBuilding C object test/CMakeFiles/munit.dir/munit/munit.c.o[0m
[  9%] [1m[34mAutomatic MOC for target placebo-libav-impl[0m
[ 10%] [1m[34mAutomatic MOC and UIC for target cpp-steam-tools[0m
[ 11%] [1m[34mGenerating takion.pb.c, takion.pb.h[0m
[ 11%] Built target cpp-steam-tools_autogen
[ 11%] Built target placebo-libav-impl_autogen
[ 12%] [32mBuilding CXX object third-party/cpp-steam-tools/CMakeFiles/cpp-steam-tools.dir/cpp-steam-tools_autogen/mocs_compilation.cpp.o[0m
[ 13%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_w128.c.o[0m
[ 14%] [32mBuilding CXX object third-party/cpp-steam-tools/CMakeFiles/cpp-steam-tools.dir/src/steamtools.cpp.o[0m
[01m[K/build/source/test/munit/munit.c:802:33:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[KATOMIC_VAR_INIT[m[K'; did you mean '[01m[KATOMIC_FLAG_INIT[m[K'? [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  802 | #  define ATOMIC_UINT32_INIT(x) [01;31m[KATOMIC_VAR_INIT[m[K(x)
      |                                 [01;31m[K^~~~~~~~~~~~~~~[m[K
[01m[K/build/source/test/munit/munit.c:814:43:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KATOMIC_UINT32_INIT[m[K'
  814 | static ATOMIC_UINT32_T munit_rand_state = [01;36m[KATOMIC_UINT32_INIT[m[K(42);
      |                                           [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/test/munit/munit.c:802:33:[m[K [01;31m[Kerror: [m[Kinitializer element is not constant
  802 | #  define ATOMIC_UINT32_INIT(x) [01;31m[KATOMIC_VAR_INIT[m[K(x)
      |                                 [01;31m[K^~~~~~~~~~~~~~~[m[K
[01m[K/build/source/test/munit/munit.c:814:43:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KATOMIC_UINT32_INIT[m[K'
  814 | static ATOMIC_UINT32_T munit_rand_state = [01;36m[KATOMIC_UINT32_INIT[m[K(42);
      |                                           [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[ 15%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_rand.c.o[0m
make[2]: *** [test/CMakeFiles/munit.dir/build.make:79: test/CMakeFiles/munit.dir/munit/munit.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:923: test/CMakeFiles/munit.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 16%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_general.c.o[0m
[ 17%] [32mBuilding CXX object third-party/cpp-steam-tools/CMakeFiles/cpp-steam-tools.dir/src/steamshortcutentry.cpp.o[0m
[ 17%] [1m[32mLinking C static library libsdeck.a[0m
[ 17%] [32mBuilding C object third-party/CMakeFiles/gf_complete.dir/gf-complete/src/gf_cpu.c.o[0m
[ 17%] [32mBuilding CXX object third-party/cpp-steam-tools/CMakeFiles/cpp-steam-tools.dir/src/vdfstatemachine.cpp.o[0m
[ 17%] Built target sdeck
[ 18%] [1m[32mLinking C static library libgf_complete.a[0m
Writing to takion.pb.h and takion.pb.c
[ 18%] Built target chiaki-pb
[ 18%] Built target gf_complete
In file included from [01m[K/build/source/third-party/cpp-steam-tools/src/steamtools.cpp:10[m[K:
[01m[K/build/source/third-party/cpp-steam-tools/src/../include/vdf_parser.hpp:[m[K In function '[01m[Kstd::string tyti::vdf::detail::[01;32m[Kstring_converter[m[K(const std::wstring&)[m[K':
[01m[K/build/source/third-party/cpp-steam-tools/src/../include/vdf_parser.hpp:127:10:[m[K [01;35m[Kwarning: [m[K'[01m[Ktemplate<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  127 |     std::[01;35m[Kwstring_convert[m[K<
      |          [01;35m[K^~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/locale:47[m[K,
                 from [01m[K/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/fs_path.h:36[m[K,
                 from [01m[K/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/filesystem:54[m[K,
                 from [01m[K/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qfile.h:14[m[K,
                 from [01m[K/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qfileinfo.h:9[m[K,
                 from [01m[K/build/source/third-party/cpp-steam-tools/src/steamtools.cpp:4[m[K:
[01m[K/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/locale_conv.h:262:33:[m[K [01;36m[Knote: [m[Kdeclared here
  262 |     class _GLIBCXX17_DEPRECATED [01;36m[Kwstring_convert[m[K
      |                                 [01;36m[K^~~~~~~~~~~~~~~[m[K
[ 19%] [1m[32mLinking CXX shared library libcpp-steam-tools.so[0m
[ 20%] Built target cpp-steam-tools
make: *** [Makefile:166: all] Error 2
```
