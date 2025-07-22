From: "benedikt-weyer" <benedikt-weyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ladybird
Date: Tue, 22 Jul 2025 14:59:45 +0000
Message-ID: <427471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427471
X-GitHub-Login: benedikt-weyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. clone nixpkgs nixos-unstable repo
2. enter nix shell
3. run `nix-build -A ladybird`

Output:
```
nix-build -A ladybird
this derivation will be built:
  /nix/store/bisqvg1644vbxh9z1jxkdd4mw01yckl0-ladybird-0-unstable-2025-06-27.drv
building '/nix/store/bisqvg1644vbxh9z1jxkdd4mw01yckl0-ladybird-0-unstable-2025-06-27.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/ncbdhqv5jdgnqj0b7s3blsx9j8grki9i-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
set(CACERT_VERSION "2025-05-20")
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/share/doc/ladybird -DCMAKE_INSTALL_INFODIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/include -DCMAKE_INSTALL_SBINDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/afi7kscic4da721ks45rmrr2s10mc9wr-ladybird-0-unstable-2025-06-27 -DENABLE_LTO_FOR_RELEASE:BOOL=FALSE -DSERENITY_CACHE_DIR=Caches -DENABLE_NETWORK_DOWNLOADS=OFF -DCMAKE_INSTALL_LIBEXECDIR=libexec
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CXX_COMPILER_SUPPORTS_BLOCKS
-- Performing Test CXX_COMPILER_SUPPORTS_BLOCKS - Failed
-- Performing Test CXX_COMPILER_SUPPORTS_OBJC_ARC
-- Performing Test CXX_COMPILER_SUPPORTS_OBJC_ARC - Failed
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Skipping download of https://curl.se/ca/cacert-2025-05-20.pem, expecting it to have been downloaded to /build/source/build/Caches/CACERT
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:--gdb-index - Failed
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions
-- Performing Test LAGOM_LINKER_SUPPORTS_LINKER:-Bsymbolic-non-weak-functions - Failed
-- Looking for backtrace
-- Looking for backtrace - found
-- backtrace facility detected in default set of libraries
-- Found Backtrace: /nix/store/vm10zh43xgfxvgrqs8brz6v6xyrq9qin-glibc-2.40-66-dev/include
-- Found ZLIB: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found PkgConfig: /nix/store/rxz7i1sj19nrcmyk4sg49i2h1vfaazby-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libtommath'
--   Found libtommath, version 1.3.0
-- Found OpenSSL: /nix/store/wadq4gzybbvg5243d90l9x4mw3459r3a-openssl-3.5.1/lib/libcrypto.so (found version "3.5.1")
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Found Python3: /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter
-- Found ICU: /nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/include (found suitable version "76.1", minimum required is "76") found components: data i18n uc
-- Skipping download of https://raw.githubusercontent.com/publicsuffix/list/master/public_suffix_list.dat, expecting it to be in /build/source/build/Caches/PublicSuffix/public_suffix_list.dat
-- Found Fontconfig: /nix/store/543757pg6b05fhmqk6xcfahah86i9srp-fontconfig-2.16.2-lib/lib/libfontconfig.so (found version "2.16.2")
-- Could NOT find unofficial-skia (missing: unofficial-skia_DIR)
-- Checking for modules 'skia=129;skia'
--   Found skia, version 129
--   Found skia, version 129
-- Checking for module 'libwoff2dec'
--   Found libwoff2dec, version 1.0.2
-- Found JPEG: /nix/store/15rkcy8rnhnv4cbai5q7dgsmhpj7nznj-libjpeg-turbo-3.1.1/lib/libjpeg.so (found version "62")
-- Found PNG: /nix/store/4h3bvqsxa229qdqrw7z9spdzsqahs2hn-libpng-apng-1.6.47/lib/libpng.so (found version "1.6.47")
-- Found the following WebP libraries:
--  WebP (required): /nix/store/wk05camjjqm2gmw8aqckc9hswih2627a-libwebp-1.5.0/lib/libwebp.so
--  webpdemux (optional): /nix/store/wk05camjjqm2gmw8aqckc9hswih2627a-libwebp-1.5.0/lib/libwebpdemux.so
--  mux (optional): /nix/store/wk05camjjqm2gmw8aqckc9hswih2627a-libwebp-1.5.0/lib/libwebpmux.so
--  decoder (optional): /nix/store/wk05camjjqm2gmw8aqckc9hswih2627a-libwebp-1.5.0/lib/libwebpdecoder.so
-- Found WebP: /nix/store/wk05camjjqm2gmw8aqckc9hswih2627a-libwebp-1.5.0/include
-- Performing Test LIBPNG_HAS_APNG
-- Performing Test LIBPNG_HAS_APNG - Success
-- Checking for module 'libjxl'
--   Found libjxl, version 0.11.1
Package lcms2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `lcms2.pc'
to the PKG_CONFIG_PATH environment variable
Package 'lcms2', required by 'libjxl_cms', not found
Package lcms2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `lcms2.pc'
to the PKG_CONFIG_PATH environment variable
Package 'lcms2', required by 'libjxl_cms', not found
Package lcms2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `lcms2.pc'
to the PKG_CONFIG_PATH environment variable
Package 'lcms2', required by 'libjxl_cms', not found
Package lcms2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `lcms2.pc'
to the PKG_CONFIG_PATH environment variable
Package 'lcms2', required by 'libjxl_cms', not found
-- Checking for module 'libpulse'
--   Found libpulse, version 17.0
-- Checking for module 'libavcodec'
--   Found libavcodec, version 61.19.101
-- Checking for module 'libavformat'
--   Found libavformat, version 61.7.100
-- Checking for module 'libavutil'
--   Found libavutil, version 59.39.100
-- Could NOT find unofficial-skia (missing: unofficial-skia_DIR)
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found SQLite3: /nix/store/v3j55hawjfrv8ffmf43dhkjfykl0pwc3-sqlite-3.50.1-dev/include (found version "3.50.1")
-- Performing Test ASSERT_FAIL_HAS_INT
-- Performing Test ASSERT_FAIL_HAS_INT - Failed
-- Found OpenGL: /nix/store/iyy1g70fhkz3hsrckbmbqgxik1j9779c-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/sgv2i8cvlpi8ly21xwdl8dvgia50x2mc-vulkan-headers-1.4.313.0/include
-- Found CURL: /nix/store/qra9dfwfkpz7h6ng3489lsww2sr3gjyd-curl-8.14.1/lib/libcurl.so (found version "8.14.1")
-- Configuring done (8.0s)
CMake Error in Libraries/LibGfx/CMakeLists.txt:
  Imported target "avif" includes non-existent path

    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done (0.7s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
error: builder for '/nix/store/bisqvg1644vbxh9z1jxkdd4mw01yckl0-ladybird-0-unstable-2025-06-27.drv' failed with exit code 1;
       last 25 log lines:
       > CMake Error in Libraries/LibGfx/CMakeLists.txt:
       >   Imported target "avif" includes non-existent path
       >
       >     "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"
       >
       >   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
       >
       >   * The path was deleted, renamed, or moved to another location.
       >
       >   * An install or uninstall procedure did not complete successfully.
       >
       >   * The installation package was faulty and references files it does not
       >   provide.
       >
       >
       > 
       > -- Generating done (0.7s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/bisqvg1644vbxh9z1jxkdd4mw01yckl0-ladybird-0-unstable-2025-06-27.drv
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303227435

### Relevant log output

```console
CMake Error in Libraries/LibGfx/CMakeLists.txt:
  Imported target "avif" includes non-existent path

    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

### Additional context

I think this is an issue with the libavif package: Because some CMake config files hardcode include paths that are breaking multi-output package installations

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250718.f01fe91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos-24.11"`
 - nixpkgs: `/nix/store/4878dzkl1bdxv6wqavzy7bdracvl9q16-source`

### Notify maintainers

@fgaz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427471
