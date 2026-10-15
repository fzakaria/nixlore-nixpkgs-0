From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: limo
Date: Thu, 15 Oct 2026 01:16:49 +0000
Message-ID: <574214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574214
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Using nixpkgs-unstable ca1659429c950a11a565b5764e37a1b704e17ec8
Build limo
Observe failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349105933

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/572slhpbzwarw66hnr5b53bs9c1rm2hg-source
source root is source
Running phase: patchPhase
applying patch /nix/store/z6f86jfk0gnv58a4zbvicawl6755m00c-remove-unrar.patch
patching file src/core/installer.cpp
Hunk #3 succeeded at 48 (offset -1 lines).
Hunk #4 succeeded at 424 (offset -6 lines).
Hunk #5 succeeded at 456 (offset -6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/share/doc/Limo -DCMAKE_INSTALL_INFODIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2/lib -DCMAKE_STRIP=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2 -DLIMO_INSTALL_PREFIX:STRING=/nix/store/k6if5z2jwwxh9j84xipvx2skhw0f6w9c-limo-1.2.2 -DLIBUNRAR_PATH:STRING= -DLIBUNRAR_INCLUDE_DIR:STRING=
-- The CXX compiler identification is GNU 16.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/b9izmrfjp0qnnyahdwwrzdwi87s1h179-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'jsoncpp'
--   Found jsoncpp, version 1.9.8
-- Found LibArchive: /nix/store/xjn862icpw4y48i3mnyl2bgxx30fsjbp-libarchive-3.8.9-lib/lib/libarchive.so (found version "3.8.9")
-- Checking for module 'pugixml'
--   Found pugixml, version 1.16
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found CURL: /nix/store/36alc2mwna4nzf6djdj2hvh4w4r3cai5-curl-8.22.0/lib/libcurl.so (found version "8.22.0")
-- Found OpenSSL: /nix/store/cxd8d2vg70c3pa31v2473hphaa1v0j44-openssl-3.5.8/lib/libcrypto.so (found version "3.5.8")
-- Checking for module 'liblz4'
--   Found liblz4, version 1.10.0
-- Checking for module 'libzstd'
--   Found libzstd, version 1.5.7
-- Found ZLIB: /nix/store/wgw25d181h0qks7qsfp1bh7c5nd3f0s7-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Configuring done (5.4s)
-- Generating done (0.2s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[  0%] Built target core_autogen_timestamp_deps
[  1%] Automatic MOC and UIC for target core
[  1%] Built target core_autogen
[  2%] Building CXX object CMakeFiles/core.dir/core_autogen/mocs_compilation.cpp.o
[  3%] Building CXX object CMakeFiles/core.dir/src/core/autotag.cpp.o
[  4%] Building CXX object CMakeFiles/core.dir/src/core/backupmanager.cpp.o
[  5%] Building CXX object CMakeFiles/core.dir/src/core/backuptarget.cpp.o
[  6%] Building CXX object CMakeFiles/core.dir/src/core/bg3deployer.cpp.o
[  7%] Building CXX object CMakeFiles/core.dir/src/core/bg3pakfile.cpp.o
[  8%] Building CXX object CMakeFiles/core.dir/src/core/bg3plugin.cpp.o
[  9%] Building CXX object CMakeFiles/core.dir/src/core/casematchingdeployer.cpp.o
[ 10%] Building CXX object CMakeFiles/core.dir/src/core/changelogentry.cpp.o
[ 11%] Building CXX object CMakeFiles/core.dir/src/core/cryptography.cpp.o
[ 12%] Building CXX object CMakeFiles/core.dir/src/core/deployer.cpp.o
[ 13%] Building CXX object CMakeFiles/core.dir/src/core/deployerfactory.cpp.o
[ 14%] Building CXX object CMakeFiles/core.dir/src/core/editautotagaction.cpp.o
[ 15%] Building CXX object CMakeFiles/core.dir/src/core/editmanualtagaction.cpp.o
[ 16%] Building CXX object CMakeFiles/core.dir/src/core/fomod/dependency.cpp.o
[ 17%] Building CXX object CMakeFiles/core.dir/src/core/fomod/fomodinstaller.cpp.o
[ 18%] Building CXX object CMakeFiles/core.dir/src/core/installer.cpp.o
[ 19%] Building CXX object CMakeFiles/core.dir/src/core/log.cpp.o
[ 20%] Building CXX object CMakeFiles/core.dir/src/core/lootdeployer.cpp.o
[ 21%] Building CXX object CMakeFiles/core.dir/src/core/lspakextractor.cpp.o
[ 22%] Building CXX object CMakeFiles/core.dir/src/core/manualtag.cpp.o
[ 23%] Building CXX object CMakeFiles/core.dir/src/core/mod.cpp.o
[ 24%] Building CXX object CMakeFiles/core.dir/src/core/moddedapplication.cpp.o
[ 25%] Building CXX object CMakeFiles/core.dir/src/core/nexus/api.cpp.o
[ 26%] Building CXX object CMakeFiles/core.dir/src/core/nexus/file.cpp.o
[ 27%] Building CXX object CMakeFiles/core.dir/src/core/nexus/mod.cpp.o
[ 28%] Building CXX object CMakeFiles/core.dir/src/core/openmwarchivedeployer.cpp.o
[ 29%] Building CXX object CMakeFiles/core.dir/src/core/openmwplugindeployer.cpp.o
[ 30%] Building CXX object CMakeFiles/core.dir/src/core/pathutils.cpp.o
[ 31%] Building CXX object CMakeFiles/core.dir/src/core/plugindeployer.cpp.o
[ 32%] Building CXX object CMakeFiles/core.dir/src/core/progressnode.cpp.o
In file included from /build/source/src/core/progressnode.cpp:1:
/build/source/src/core/progressnode.h:45:16: error: 'uint64_t' has not been declared
   45 |   void advance(uint64_t num_steps = 1);
      |                ^~~~~~~~
/build/source/src/core/progressnode.h:11:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   10 | #include <optional>
  +++ |+#include <cstdint>
   11 | #include <vector>
/build/source/src/core/progressnode.h:55:22: error: 'uint64_t' has not been declared
   55 |   void setTotalSteps(uint64_t total_steps);
      |                      ^~~~~~~~
/build/source/src/core/progressnode.h:55:22: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/core/progressnode.h:98:3: error: 'uint64_t' does not name a type
   98 |   uint64_t cur_step_ = 0;
      |   ^~~~~~~~
/build/source/src/core/progressnode.h:98:3: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/core/progressnode.h:100:3: error: 'uint64_t' does not name a type
  100 |   uint64_t total_steps_;
      |   ^~~~~~~~
/build/source/src/core/progressnode.h:100:3: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/core/progressnode.cpp:20:6: error: variable or field 'advance' declared void
   20 | void ProgressNode::advance(uint64_t num_steps)
      |      ^~~~~~~~~~~~
/build/source/src/core/progressnode.cpp:20:28: error: 'uint64_t' was not declared in this scope
   20 | void ProgressNode::advance(uint64_t num_steps)
      |                            ^~~~~~~~
/build/source/src/core/progressnode.cpp:4:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
    3 | #include <numeric>
  +++ |+#include <cstdint>
    4 | 
/build/source/src/core/progressnode.cpp: In member function 'int ProgressNode::totalSteps() const':
/build/source/src/core/progressnode.cpp:34:10: error: 'total_steps_' was not declared in this scope; did you mean 'totalSteps'?
   34 |   return total_steps_;
      |          ^~~~~~~~~~~~
      |          totalSteps
/build/source/src/core/progressnode.cpp: At global scope:
/build/source/src/core/progressnode.cpp:37:6: error: variable or field 'setTotalSteps' declared void
   37 | void ProgressNode::setTotalSteps(uint64_t total_steps)
      |      ^~~~~~~~~~~~
/build/source/src/core/progressnode.cpp:37:34: error: 'uint64_t' was not declared in this scope
   37 | void ProgressNode::setTotalSteps(uint64_t total_steps)
      |                                  ^~~~~~~~
/build/source/src/core/progressnode.cpp:37:34: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
make[2]: *** [CMakeFiles/core.dir/build.make:499: CMakeFiles/core.dir/src/core/progressnode.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/core.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

The last modification to the limo package was a year ago, but I noticed this issue within the past 2 weeks when Limo was working around 2 months ago. Something else in nixpkgs was changed in that time frame that caused this

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-zen1, NixOS, 26.05 (Yarara), 26.05.20261012.7993f34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5asg9p28d93d13jq7ddpqc25djza5wml-source`

### Notify maintainers

@TomaSajt @MattSturgeon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574214
