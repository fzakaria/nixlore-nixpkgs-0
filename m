From: "arturocs" <arturocs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.pcsx2
Date: Tue, 07 Oct 2025 07:31:27 +0000
Message-ID: <449393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449393
X-GitHub-Login: arturocs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=channel:nixos-unstable -p libretro.pcsx2

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/search?query=libretro.pcsx2

### Relevant log output
```console
unpacking 'https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz' into the Git cache...
this derivation will be built:
  /nix/store/khdiw65mfrxs8ssa1q1shbwkl6al371d-libretro-pcsx2-0-unstable-2025-09-14.drv
building '/nix/store/khdiw65mfrxs8ssa1q1shbwkl6al371d-libretro-pcsx2-0-unstable-2025-09-14.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lk4z54nnbmrfalf5dffya8057cxgzd99-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/share/doc/Pcsx2 -DCMAKE_INSTALL_INFODIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xwqf90xrngpyimqg4wxk66y0ichx3iyh-libretro-pcsx2-0-unstable-2025-09-14
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Building with GNU GCC
-- Cross compilation is disabled.
-- Compiling a x86_64 build on a x86_64 host.
-- Looking for lzma_auto_decoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_auto_decoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Looking for lzma_easy_encoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_easy_encoder in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Looking for lzma_lzma_preset in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so
-- Looking for lzma_lzma_preset in /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so - found
-- Found LibLZMA: /nix/store/swqs30pymm3ymv2qnkzs353xmpgr80jr-xz-5.8.1/lib/liblzma.so (found version "5.8.1")
-- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Libc: /nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/librt.so;/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/libdl.so;/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/libm.so
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Module support is disabled.
-- Version: 8.1.1
-- Build type: Release
-- CXX_STANDARD: 11
-- Performing Test has_std_11_flag
-- Performing Test has_std_11_flag - Success
-- Performing Test has_std_0x_flag
-- Performing Test has_std_0x_flag - Success
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS - Success
-- Performing Test FMT_HAS_VARIANT
-- Performing Test FMT_HAS_VARIANT - Success
-- Required features: cxx_variadic_templates
-- Looking for strtod_l
-- Looking for strtod_l - not found
-- ryml: using C++ standard: C++11
-- ryml: setting C++ standard: 11
-- ryml: setting C++ standard required: ON
-- ryml: importing subproject c4core (SUBDIRECTORY)... /build/source/3rdparty/rapidyaml/rapidyaml/ext/c4core
-- c4core: using C++ standard: C++11
CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:1886 (elseif):
  ELSEIF called with no arguments, it will be skipped.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:1724 (c4_add_target)
  3rdparty/rapidyaml/rapidyaml/ext/c4core/CMakeLists.txt:88 (c4_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2560 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
  3rdparty/rapidyaml/rapidyaml/ext/c4core/CMakeLists.txt:103 (c4_install_exports)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2612 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
  3rdparty/rapidyaml/rapidyaml/ext/c4core/CMakeLists.txt:103 (c4_install_exports)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:1886 (elseif):
  ELSEIF called with no arguments, it will be skipped.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:1724 (c4_add_target)
  3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:27 (c4_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- ryml: -----> target ryml PUBLIC incorporating lib c4core
CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2560 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
  3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:79 (c4_install_exports)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2612 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
  3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:79 (c4_install_exports)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc
CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/khdiw65mfrxs8ssa1q1shbwkl6al371d-libretro-pcsx2-0-unstable-2025-09-14.drv' failed with exit code 1;
       last 25 log lines:
       >   3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:79 (c4_install_exports)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Warning (dev) at 3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2612 (install):
       >   Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
       >   "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
       >   command to set the policy and suppress this warning.
       > Call Stack (most recent call first):
       >   3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
       >   3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:79 (c4_install_exports)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > -- The ASM compiler identification is GNU
       > -- Found assembler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc
       > CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/khdiw65mfrxs8ssa1q1shbwkl6al371d-libretro-pcsx2-0-unstable-2025-09-14.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.05 (Warbler), 25.05.20251004.3bcc93c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/px86fbsnq65agwvrxnylrxnxp6bpcl76-source`

### Notify maintainers

@aanderse
@edwtjo
@hrdinka
@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449393
