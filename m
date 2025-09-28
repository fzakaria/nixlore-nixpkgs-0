From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hm-18.0
Date: Sun, 28 Sep 2025 21:38:33 +0000
Message-ID: <447011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447011
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Setup immich/audiobookshelf
2. Build system
3. Get hm buid error

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/m83i3571wrh1x8v5xnxh6ykbg8gs7s35-hm-18.0.drv' failed with exit code 2;
       last 25 log lines:
       > make[2]: *** Waiting for unfinished jobs....
       > [  6%] Building CXX object source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/SEI.cpp.o
       > [  7%] Building CXX object source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/SEIFilmGrainAnalyzer.cpp.o
       > [  7%] Building CXX object source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/ContextModel3DBuffer.cpp.o
       > [  9%] Building CXX object source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/ProfileLevelTierFeatures.cpp.o
       > [  9%] Building CXX object source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/Debug.cpp.o
       > [ 10%] Building CXX object source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/SEIFilmGrainAnalyzer.cpp.o
       > [ 10%] Building CXX object source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/SEI.cpp.o
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/build.make:93: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/ContextModel3DBuffer.cpp.o] Error 1
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/build.make:149: source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/SEIFilmGrainAnalyzer.cpp.o] Error 1
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/build.make:135: source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/SEI.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:382: source/Lib/TLibCommon/CMakeFiles/TLibCommon.dir/all] Error 2
       > g++: error: unrecognized command-line option '-msse4.1'
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/build.make:121: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/ProfileLevelTierFeatures.cpp.o] Error 1
       > make[2]: *** [source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/build.make:107: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/Debug.cpp.o] Error 1
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/build.make:135: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/SEI.cpp.o] Error 1
       > g++: error: unrecognized command-line option '-msse4.1'
       > make[2]: *** [source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/build.make:149: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/__/TLibCommon/SEIFilmGrainAnalyzer.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:414: source/Lib/TLibCommonAnalyser/CMakeFiles/TLibCommonAnalyser.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
       For full logs, run:
         nix log /nix/store/m83i3571wrh1x8v5xnxh6ykbg8gs7s35-hm-18.0.drv
error: 1 dependencies of derivation '/nix/store/ry28rc92mj0znv94bvq40jgd20l5dh8g-kvazaar-2.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6x02mnimq5a8s80l0c1z99gln5njxsvx-jellyfin-ffmpeg-7.1.1-7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hj14lxaqwkkci16rb6md5mv6nwxgjaw7-immich-1.142.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m330hp2qzfxpi3zlkqdrvwfr95sp62d9-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wg1fy58alva1slfpv0h570nmfgvl8brd-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bd4mbx0czkcghqnxmy9nrmh1qa6xfk7c-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcxpz95sm0d2j4hb5kb2hv3zw1s4iwhr-nixos-system-freyja-25.11.20250919.8eaee11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r5r6pbaimh4zl4hqjww5gxlk0r8mhijx-activatable-nixos-system-freyja-25.11.20250919.8eaee11.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/447011
