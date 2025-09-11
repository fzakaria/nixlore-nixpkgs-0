From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixt: test failures
Date: Thu, 11 Sep 2025 07:42:40 +0000
Message-ID: <441987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441987
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Tests fail when building nixt.

### Steps to reproduce

Build nixt on `aarch64-darwin`.

### Expected behaviour

Tests pass

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bhq4f3b5pfxn3vymshbpd2d23rywxq3m-source
source root is source/libnixt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4 --libdir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/lib --libexecdir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/libexec --bindir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/bin --sbindir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/sbin --includedir=/nix/store/xbglfd7mli8jrfk18vgm38kjmwl84yff-nixt-2.6.4-dev/include --mandir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/man --infodir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/info --localedir=/nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=release
[1mThe Meson build system[0m
Version: 1.8.3
Source dir: [1m/private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt[0m
Build dir: [1m/private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt/build[0m
Build type: [1mnative build[0m
Project name: [1mnixt[0m
Project version: [1m2.6.4[0m
C compiler for the host machine: [1mclang[0m (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: [1mclang[0m ld64 954.16
C++ compiler for the host machine: [1mclang++[0m (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: [1mclang++[0m ld64 954.16
Host machine cpu family: [1maarch64[0m
Host machine cpu: [1maarch64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/4x6xfzg9dw82nk91v9i5rcv5shqrhaqj-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mBoost[0m found: [1;32mYES[0m [36m1.87.0[0m
Run-time dependency [1mGTest[0m found: [1;32mYES[0m [36m1.17.0[0m
Run-time dependency [1mgtest_main[0m found: [1;32mYES[0m [36m1.17.0[0m
Run-time dependency [1mnix-main[0m found: [1;32mYES[0m [36m2.28.5[0m
Run-time dependency [1mnix-expr[0m found: [1;32mYES[0m [36m2.28.5[0m
Run-time dependency [1mnix-cmd[0m found: [1;32mYES[0m [36m2.28.5[0m
Run-time dependency [1mnix-flake[0m found: [1;32mYES[0m [36m2.28.5[0m
Build targets in project: [1m2[0m

nixt [36m2.6.4[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/bin
    buildtype    : release
    includedir   : /nix/store/xbglfd7mli8jrfk18vgm38kjmwl84yff-nixt-2.6.4-dev/include
    infodir      : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/info
    libdir       : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/lib
    libexecdir   : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/libexec
    localedir    : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/locale
    mandir       : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/share/man
    prefix       : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4
    sbindir      : /nix/store/kw2g20qd7q5ap55s3p3qnhkrsg25qnsd-nixt-2.6.4/sbin
    wrap_mode    : nodownload

Found ninja-1.13.1 at /nix/store/ms5z813v67xkkd8d2iffjlkbh107y0nj-ninja-1.13.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8
[1/12] Compiling C++ object test/test-libnixt.p/Kinds.cpp.o
[2/12] Compiling C++ object lib/libnixt.dylib.p/Displacement.cpp.o
[3/12] Compiling C++ object lib/libnixt.dylib.p/Kinds.cpp.o
[4/12] Compiling C++ object lib/libnixt.dylib.p/ParentMap.cpp.o
[5/12] Compiling C++ object lib/libnixt.dylib.p/Flake.cpp.o
[6/12] Compiling C++ object lib/libnixt.dylib.p/HookExpr.cpp.o
[7/12] Compiling C++ object test/test-libnixt.p/InitEval.cpp.o
[8/12] Compiling C++ object lib/libnixt.dylib.p/Value.cpp.o
[9/12] Linking target lib/libnixt.dylib
[10/12] Generating symbol file lib/libnixt.dylib.p/libnixt.dylib.symbols
[11/12] Compiling C++ object test/test-libnixt.p/Value.cpp.o
[12/12] Linking target test/test-libnixt
buildPhase completed in 59 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ninja: no work to do.
mesonCheckPhase flags: --timeout-multiplier=0
[1/1] 🌑 unit/libnixt                   0s
[K1/1 unit/libnixt        [1;31mFAIL          [0m  0.44s   exit status 1
[1;31m>>> [0mMSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 DYLD_LIBRARY_PATH=/private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt/build/lib LD_LIBRARY_PATH=/private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt/build/lib MALLOC_PERTURB_=35 ASAN_OPTIONS=detect_leaks=0 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt/build/test/test-libnixt
 ✀  
Running main() from /tmp/nix-build-gtest-1.17.0.drv-0/source/googletest/src/gtest_main.cc
[==========] Running 7 tests from 2 test suites.
[----------] Global test environment set-up.
[----------] 2 tests from Kinds
[ RUN      ] Kinds.kindOf
[       OK ] Kinds.kindOf (0 ms)
[ RUN      ] Kinds.nameOf
[       OK ] Kinds.nameOf (0 ms)
[----------] 2 tests from Kinds (0 ms total)

[----------] 5 tests from ValueTest
[ RUN      ] ValueTest.IsOption_neg
unknown file: Failure
C++ exception with description "filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]" thrown in the test fixture's constructor.

[  FAILED  ] ValueTest.IsOption_neg (1 ms)
[ RUN      ] ValueTest.IsOption_pos
unknown file: Failure
C++ exception with description "filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]" thrown in the test fixture's constructor.

[  FAILED  ] ValueTest.IsOption_pos (0 ms)
[ RUN      ] ValueTest.IsDerivation_neg
unknown file: Failure
C++ exception with description "filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]" thrown in the test fixture's constructor.

[  FAILED  ] ValueTest.IsDerivation_neg (0 ms)
[ RUN      ] ValueTest.IsDerivation_pos
unknown file: Failure
C++ exception with description "filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]" thrown in the test fixture's constructor.

[  FAILED  ] ValueTest.IsDerivation_pos (0 ms)
[ RUN      ] ValueTest.selectAttrPath
unknown file: Failure
C++ exception with description "filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]" thrown in the test fixture's constructor.

[  FAILED  ] ValueTest.selectAttrPath (0 ms)
[----------] 5 tests from ValueTest (1 ms total)

[----------] Global test environment tear-down
[==========] 7 tests from 2 test suites ran. (1 ms total)
[  PASSED  ] 2 tests.
[  FAILED  ] 5 tests, listed below:
[  FAILED  ] ValueTest.IsOption_neg
[  FAILED  ] ValueTest.IsOption_pos
[  FAILED  ] ValueTest.IsDerivation_neg
[  FAILED  ] ValueTest.IsDerivation_pos
[  FAILED  ] ValueTest.selectAttrPath

 5 FAILED TESTS



Summary of Failures:

1/1 unit/libnixt [1;31mFAIL          [0m  0.44s   exit status 1

Ok:                0   
Fail:              1   

Full log written to /private/tmp/nix-build-nixt-2.6.4.drv-0/source/libnixt/build/meson-logs/testlog.txt
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@inclyc @Ruixi-rebirth @Aleksanaa @redyf

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441987
