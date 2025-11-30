From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retdec
Date: Sun, 30 Nov 2025 14:10:04 +0000
Message-ID: <466575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466575
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix-shell -p retdec
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/an9wda604ldqvqw3v90g4jq431sv3hdl-retdec-5.0.drv
building '/nix/store/an9wda604ldqvqw3v90g4jq431sv3hdl-retdec-5.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/992k9x4mwczgsaj24hgk5l8yimv4fami-source
source root is source
Running phase: patchPhase
applying patch /nix/store/qrl0syp8kw87hvbc026g4m7dzp4s023q-dbaab2c3d17b1eae22c581e8ab6bfefadf4ef6ae.patch
patching file cmake/deps.cmake
patching file include/retdec/ctypes/enum_type.h
patching file include/retdec/fileformat/types/dotnet_headers/metadata_header.h
patching file include/retdec/fileformat/types/dotnet_headers/metadata_table.h
patching file include/retdec/fileformat/types/export_table/export.h
patching file include/retdec/fileformat/types/import_table/import.h
patching file include/retdec/fileformat/types/note_section/elf_core.h
patching file include/retdec/fileformat/types/relocation_table/relocation.h
patching file include/retdec/fileformat/types/rich_header/linker_info.h
patching file include/retdec/fileformat/types/rich_header/rich_header.h
patching file include/retdec/fileformat/types/strings/string.h
patching file include/retdec/fileformat/types/tls_info/tls_info.h
patching file include/retdec/fileformat/utils/byte_array_buffer.h
patching file include/retdec/pdbparser/pdb_utils.h
patching file include/retdec/utils/conversion.h
patching file include/retdec/utils/file_io.h
patching file include/retdec/utils/string.h
patching file include/retdec/yaracpp/yara_meta.h
patching file src/fileformat/types/tls_info/tls_info.cpp
patching file src/fileinfo/file_information/file_information_types/elf_core.h
patching file src/pat2yara/logic.h
patching file src/unpackertool/arg_handler.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
checking CAPSTONE dependency matches deps.cmake...
checking KEYSTONE dependency matches deps.cmake...
checking LLVM dependency matches deps.cmake...
checking SUPPORT_PKG dependency matches deps.cmake...
checking YARA dependency matches deps.cmake...
checking YARAMOD dependency matches deps.cmake...
'/nix/store/wn8p6ah6qz0imwd6xjadycz2dijzh63f-install-share.py' -> './support/install-share.py'
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/share/doc/retdec -DCMAKE_INSTALL_INFODIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0/lib -DCMAKE_STRIP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0 -DRETDEC_TESTS:BOOL=TRUE -DRETDEC_DEV_TOOLS:BOOL=TRUE -DRETDEC_COMPILE_YARA:BOOL=TRUE -DCAPSTONE_URL:STRING=/nix/store/gang9svhkvzvzv8dnqpyjyakggmqnrxg-source -DKEYSTONE_URL:STRING=/nix/store/aa8zpvpchp7haj3zy18zkrrjyinbf478-source -DLLVM_URL:STRING=/nix/store/hjkflmddwc7x5rix7qsni0n55dxmbns3-source -DSUPPORT_PKG_URL:STRING=/nix/store/vnp5r6jzmwc8k4in98lg26lsr2gmbp5x-source -DYARA_URL:STRING=/nix/store/z1jz22b6hx2j7vsd3lh9a1rygnywbryd-source -DYARAMOD_URL:STRING=/nix/store/ar891z02zs12nxfhjjmma7d76v0646qk-source
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Python3: /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 (found suitable version "3.13.9", minimum required is "3.4") found components: Interpreter
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Found OpenSSL: /nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib/libcrypto.so (found suitable version "3.6.0", minimum required is "1.1.1")
-- Capstone: using remote Capstone revision.
-- Found GTest: /nix/store/ipm1n5zjglpyc0rf4vf6l5kmzmkg0ff9-gtest-1.17.0-dev/lib/cmake/GTest/GTestConfig.cmake (found version "1.17.0")
-- Found Threads: TRUE
-- Googletest: using remote Googletest revision.
-- Keystone: using remote Keystone revision.
-- Found ZLIB: /nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- LLVM: using remote LLVM revision.
-- YARA: using remote YARA revision.
-- YaraMod: using remote YaraMod revision.
-- Found OpenSSL: /nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib/libcrypto.so (found suitable version "3.6.0", minimum required is "1.0.1")
-- -- Library stdc++fs NOT found & Linux+GCC -> Linking with stdc++fs
-- Configuring done (1.8s)
-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j4 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
[  1%] Building C object deps/authenticode-parser/CMakeFiles/authenticode.dir/src/authenticode.c.o
[  1%] Building C object deps/stb/CMakeFiles/stb.dir/stb_image.c.o
[  1%] Creating directories for 'capstone-project'
[  1%] Creating directories for 'keystone-project'
[  1%] Performing download step (DIR copy) for 'capstone-project'
[  1%] Performing download step (DIR copy) for 'keystone-project'
-- keystone-project download command succeeded.  See also /build/source/build/external/src/keystone-project-stamp/keystone-project-download-*.log
[  1%] No update step for 'keystone-project'
-- capstone-project download command succeeded.  See also /build/source/build/external/src/capstone-project-stamp/capstone-project-download-*.log
[  1%] No patch step for 'keystone-project'
[  1%] No update step for 'capstone-project'
[  2%] Performing configure step for 'keystone-project'
[  2%] No patch step for 'capstone-project'
CMake Error at /build/source/build/external/src/keystone-project-stamp/keystone-project-configure-Release.cmake:49 (message):
  Command failed: 1

   '/nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/bin/cmake' '-DCMAKE_INSTALL_PREFIX=/build/source/build/deps/install/keystone' '-DCMAKE_BUILD_TYPE=Release' '-DPYTHON_EXECUTABLE=/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13' '-DKEYSTONE_BUILD_STATIC_RUNTIME=OFF' '-DCMAKE_C_COMPILER=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc' '-DCMAKE_CXX_COMPILER=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++' '-DCMAKE_POSITION_INDEPENDENT_CODE=ON' '-DCMAKE_LIBTOOL=' '-GUnix Makefiles' '-S' '/build/source/build/external/src/keystone-project' '-B' '/build/source/build/external/src/keystone-project-build'

  See also

    /build/source/build/external/src/keystone-project-stamp/keystone-project-configure-*.log


make[2]: *** [deps/keystone/CMakeFiles/keystone-project.dir/build.make:92: external/src/keystone-project-stamp/keystone-project-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1734: deps/keystone/CMakeFiles/keystone-project.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  2%] Building C object deps/authenticode-parser/CMakeFiles/authenticode.dir/src/helper.c.o
[  2%] Performing configure step for 'capstone-project'
[  2%] Building C object deps/authenticode-parser/CMakeFiles/authenticode.dir/src/structs.c.o
[  2%] Building C object deps/authenticode-parser/CMakeFiles/authenticode.dir/src/countersignature.c.o
[  2%] Building C object deps/authenticode-parser/CMakeFiles/authenticode.dir/src/certificate.c.o
[  2%] Linking C static library libretdec-authenticode.a
[  2%] Built target authenticode
-- capstone-project configure command succeeded.  See also /build/source/build/external/src/capstone-project-stamp/capstone-project-configure-*.log
[  2%] Performing build step for 'capstone-project'
[  2%] Linking C static library libretdec-stb.a
[  2%] Built target stb
-- capstone-project build command succeeded.  See also /build/source/build/external/src/capstone-project-stamp/capstone-project-build-*.log
[  2%] Performing install step for 'capstone-project'
[ 72%] Built target capstone
[100%] Built target cstool
Install the project...
-- Install configuration: "Release"
-- Installing: /build/source/build/deps/install/capstone/include/capstone/arm64.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/arm.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/capstone.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/evm.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/wasm.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/mips.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/ppc.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/x86.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/sparc.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/systemz.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/xcore.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/m68k.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/tms320c64x.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/m680x.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/mos65xx.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/bpf.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/riscv.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/platform.h
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config-version.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/libcapstone.a
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets-release.cmake
-- Installing: /build/source/build/deps/install/capstone/bin/cstool
-- Installing: /build/source/build/deps/install/capstone/lib64/pkgconfig/capstone.pc
[  2%] Performing movelib64 step for 'capstone-project'
[  2%] Completed 'capstone-project'
[  2%] Built target capstone-project
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/an9wda604ldqvqw3v90g4jq431sv3hdl-retdec-5.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3qlar79k4syjbnzg8dkm0nr8s9hcqjx5-retdec-5.0
       Last 25 log lines:
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/wasm.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/mips.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/ppc.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/x86.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/sparc.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/systemz.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/xcore.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/m68k.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/tms320c64x.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/m680x.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/mos65xx.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/bpf.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/riscv.h
       > -- Installing: /build/source/build/deps/install/capstone/include/capstone/platform.h
       > -- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config.cmake
       > -- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config-version.cmake
       > -- Installing: /build/source/build/deps/install/capstone/lib64/libcapstone.a
       > -- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets.cmake
       > -- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets-release.cmake
       > -- Installing: /build/source/build/deps/install/capstone/bin/cstool
       > -- Installing: /build/source/build/deps/install/capstone/lib64/pkgconfig/capstone.pc
       > [  2%] Performing movelib64 step for 'capstone-project'
       > [  2%] Completed 'capstone-project'
       > [  2%] Built target capstone-project
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/an9wda604ldqvqw3v90g4jq431sv3hdl-retdec-5.0.drv
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, Athena OS Nix, 26.05 (Yarara), 26.05pre903292.2fad6eac6077`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6dfdza7m1wcp5ykldva89y98l3xdyzj4-nixos/nixos`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@katrinafyi 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466575
