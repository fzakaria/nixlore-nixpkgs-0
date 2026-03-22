From: "sam-tee" <sam-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hyprgrass
Date: Sun, 22 Mar 2026 22:24:43 +0000
Message-ID: <502324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502324
X-GitHub-Login: sam-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs#hyprlandPlugins.hyprgrass

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324509559

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/y8l30by60pxq03yqzx2c60swc9zdkabi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08 --libdir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/lib --libexecdir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/libexec --bindir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/bin --sbindir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/sbin --includedir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/include --mandir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/man --infodir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/info --localedir=/nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.10.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: hyprgrass
Project version: v0.8.2
C compiler for the host machine: gcc (gcc 15.2.0 "gcc (GCC) 15.2.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C++ supports arguments -std=c++23: YES 
meson.build:8: WARNING: Consider using the built-in option for language standard version instead of using "-std=c++23".
Found pkg-config: YES (/nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency hyprland found: YES 0.54.2
Run-time dependency wftouch found: YES 0.0
Run-time dependency pixman-1 found: YES 0.46.4
Run-time dependency libinput found: YES 1.29.2
Run-time dependency wayland-server found: YES 1.24.0
Run-time dependency xkbcommon found: YES 1.13.1
Run-time dependency libdrm found: YES 2.4.131
Configuring version.hpp using configuration
Found CMake: /nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2/bin/cmake (4.1.2)
Run-time dependency doctest found: YES 2.4.12
Build targets in project: 3

hyprgrass v0.8.2

  User defined options
    auto_features: enabled
    bindir       : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/bin
    buildtype    : plain
    includedir   : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/include
    infodir      : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/info
    libdir       : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/lib
    libexecdir   : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/libexec
    localedir    : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/locale
    mandir       : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/share/man
    prefix       : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08
    sbindir      : /nix/store/f8hdk3nc7j49n9vkbpfq6p3hlwp69v20-hyprgrass-0.8.2-unstable-2025-10-08/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/dfcn9xjmbsf8hlj2l2vfrl67d84ylczf-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/14] Compiling C++ object src/gestures/libgestures.a.p/Shared.cpp.o
[2/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[3/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[4/14] Compiling C++ object src/gestures/libgestures.a.p/CompletedGesture.cpp.o
[5/14] Compiling C++ object src/gestures/libgestures.a.p/DragGesture.cpp.o
[6/14] Linking static target src/gestures/libgestures.a
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o 
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/y56is5mi61lm904hrrd4imdkkzy93asz-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/df6d1ggswpdwjyj36zwh93ayhvn0nnpk-glm-1.0.2/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/nmy1jd1rkv7lymcb269lxcs2a0fjfhd4-hyprland-0.54.2-dev/include -I/nix/store/nmy1jd1rkv7lymcb269lxcs2a0fjfhd4-hyprland-0.54.2-dev/include/hyprland/protocols -I/nix/store/nmy1jd1rkv7lymcb269lxcs2a0fjfhd4-hyprland-0.54.2-dev/include/hyprland -I/nix/store/q2cnfcsdx0ncq0zsrnbahjq51n4jinr6-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/sg2ca88v56xnjnx3kyhpvbvn86i63881-hyprcursor-0.1.13-dev/include -I/nix/store/l48683byi7j1imhbbqlddl26l81zmrpm-hyprgraphics-0.5.0-dev/include -I/nix/store/c6wv6f5sq7mhf29pmndn6c9xpl0i93gb-hyprlang-0.6.8-dev/include -I/nix/store/7g32s4kahfdlwp3iiw9grv3w2v3ql81h-hyprutils-0.11.0-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:5:10: fatal error: src/managers/HookSystemManager.hpp: No such file or directory
    5 | #include "src/managers/HookSystemManager.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[9/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.9cf7092`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/7dgz1cqsgj8rgkzqxswf11sa5lnjkjp1-source`

### Notify maintainers

@donovanglover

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502324
