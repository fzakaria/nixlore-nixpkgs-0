From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprland
Date: Tue, 04 Aug 2026 16:21:02 +0000
Message-ID: <549201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549201
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:nixos/nixpkgs/nixos-unstable#hyprland
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340749669

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yls1h22774lz4jvx2w6mzrbi64lck59j-source
source root is source
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=RelWithDebInfo -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/share/doc/hyprland -DCMAKE_INSTALL_INFODIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0gfvyilrvm2qayvx404pndz9q6dxqn8n-hyprland-0.56.1-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/qx9mwl1v8ry7sxfgc2fpsp72fmay2m73-hyprland-0.56.1-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1/lib -DCMAKE_STRIP=/nix/store/6snlc83x4kakb3n534njn1r8gbbvfzcd-gcc-wrapper-16.1.0/bin/strip -DCMAKE_RANLIB=/nix/store/6snlc83x4kakb3n534njn1r8gbbvfzcd-gcc-wrapper-16.1.0/bin/ranlib -DCMAKE_AR=/nix/store/6snlc83x4kakb3n534njn1r8gbbvfzcd-gcc-wrapper-16.1.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1 -DBUILT_WITH_NIX:BOOL=TRUE -DCMAKE_DISABLE_PRECOMPILE_HEADERS:BOOL=TRUE -DNO_SYSTEMD:BOOL=FALSE -DNO_UWSM:BOOL=FALSE -DNO_XWAYLAND:BOOL=FALSE -DTRACY_ENABLE:BOOL=FALSE
-- The C compiler identification is GNU 16.1.0
-- The CXX compiler identification is GNU 16.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/6snlc83x4kakb3n534njn1r8gbbvfzcd-gcc-wrapper-16.1.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/6snlc83x4kakb3n534njn1r8gbbvfzcd-gcc-wrapper-16.1.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Gathering git info
-- Generating shader includes
--	CM.glsl
--	blur1.frag
--	blur1.glsl
--	blur2.frag
--	blur2.glsl
--	blurFinish.glsl
--	blurfinish.frag
--	blurprepare.frag
--	blurprepare.glsl
--	border.frag
--	border.glsl
--	cm_helpers.glsl
--	constants.h
--	defines.h
--	ext.frag
--	gain.glsl
--	glitch.frag
--	gradient.glsl
--	inner_glow.frag
--	inner_glow.glsl
--	motion_blur.glsl
--	passthru.frag
--	quad.frag
--	rgbamatte.frag
--	rounding.glsl
--	shadow.frag
--	shadow.glsl
--	surface.frag
--	tex300.vert
--	tex320.vert
--	tonemap.glsl
-- Found PkgConfig: /nix/store/2l3a3fhc1nyp69mlq5ifb4mkb9mryb98-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'udis86>=1.7.2'
--   No package 'udis86' found
-- Found Python3: /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14 (found version "3.14.6") found components: Interpreter
[0mBuilding itab.c/itab.h...[0m
-- udis86 dependency not found, falling back to subproject
-- Found wayland-protocols at //nix/store/3x49w2va1a3m60v9kdcd8qxmqcz3z2w8-wayland-protocols-1.49/share/wayland-protocols
-- Found wayland-scanner pkgdatadir at //nix/store/by8lpjalxynan51w9whykw0g9qgy49md-wayland-scanner-1.26.0/share/wayland
-- Configuring Hyprland in Release with CMake
-- Checking deps...
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libOpenGL.so  found components: GLES3
-- glaze dependency not found, retrieving v7.2.0 with FetchContent
[31mCMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of glaze
Call Stack (most recent call first):
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1703 (_ep_add_download_command)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1620 (__FetchContent_populateDirect)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158 (cmake_language)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2399 (__FetchContent_Populate)
  CMakeLists.txt:144 (FetchContent_MakeAvailable)

[0m
-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4-zen1, NixOS, 26.11 (Zokor), 26.11.20260726.624af66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`



### Notify maintainers

@khaneliman @johnrtitor @NotAShelf @donovanglover @fufexan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549201
