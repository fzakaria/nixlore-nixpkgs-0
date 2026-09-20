From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ac-library
Date: Sun, 20 Sep 2026 16:24:06 +0000
Message-ID: <565282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565282
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A ac-library

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345227373

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/a40p7wp9lq85f634xqwvw9d837iadcvg-source
source root is source
Running phase: patchPhase
applying patch /nix/store/qf8cwaxlib10zi7dmwrblb9202mr0cl4-fix-char-signedness-tests.patch
patching file test/unittest/type_traits_test.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-85182-3472117483/ in /nix/store/k19iqn9yr3bqidc0pc1ipkicf5gzpxxa-ac-library-1.6-dev...
patching script interpreter paths in /nix/store/k19iqn9yr3bqidc0pc1ipkicf5gzpxxa-ac-library-1.6-dev
checking for references to /nix/var/nix/builds/nix-85182-3472117483/ in /nix/store/yi8cq3inxy6cb0a7fra7x50np4wfnbmr-ac-library-1.6...
patching script interpreter paths in /nix/store/yi8cq3inxy6cb0a7fra7x50np4wfnbmr-ac-library-1.6
/nix/store/yi8cq3inxy6cb0a7fra7x50np4wfnbmr-ac-library-1.6/bin/expander: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/bin/python3"
stripping (with command strip and flags -S) in /nix/store/yi8cq3inxy6cb0a7fra7x50np4wfnbmr-ac-library-1.6/bin
Running phase: installCheckPhase
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-85182-3472117483/source
collected 5 items                                                              [0m

test/test_expander.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                              [100%][0m

[32m============================== [32m[1m5 passed[0m[32m in 5.78s[0m[32m ===============================[0m
/nix/var/nix/builds/nix-85182-3472117483/source/test/unittest /nix/var/nix/builds/nix-85182-3472117483/source
[33mCMake Warning (author) at CMakeLists.txt:2 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-author to suppress it.
[0m
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mNot MSVC[0m
[33mCMake Warning (deprecated) at googletest/CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.
[0m
[33mCMake Warning (deprecated) at googletest/googlemock/CMakeLists.txt:39 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.
[0m
[33mCMake Warning (deprecated) at googletest/googletest/CMakeLists.txt:49 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.
[0m
-- Found Python: /nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/bin/python3.14 (found version "3.14.7") found components: Interpreter
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Configuring done (1.6s)
-- Generating done (0.1s)
-- Build files have been written to: /nix/var/nix/builds/nix-85182-3472117483/source/test/unittest/build
[  2%] [32mBuilding CXX object googletest/googletest/CMakeFiles/gtest.dir/src/gtest-all.cc.o[0m
[  4%] [1m[32mLinking CXX static library ../../lib/libgtest.a[0m
[  4%] Built target gtest
[  6%] [32mBuilding CXX object googletest/googletest/CMakeFiles/gtest_main.dir/src/gtest_main.cc.o[0m
[  9%] [1m[32mLinking CXX static library ../../lib/libgtest_main.a[0m
[  9%] Built target gtest_main
[ 11%] [32mBuilding CXX object CMakeFiles/BasicTest.dir/basic_test.cpp.o[0m
[ 13%] [1m[32mLinking CXX executable BasicTest[0m
[31mCMake Error at /nix/store/ak2ia3545lajx7np57i7fizgmiyycalf-cmake-4.4.2/share/cmake-4.4/Modules/GoogleTestAddTests.cmake:233 (message):
  Error running test executable.

    Path: '/nix/var/nix/builds/nix-85182-3472117483/source/test/unittest/build/BasicTest'
    Working directory: '/nix/var/nix/builds/nix-85182-3472117483/source/test/unittest/build'
    Timeout: '5'
    Result: Process terminated due to timeout
    Output:
      

Call Stack (most recent call first):
  BasicTest_e3b0c442_discovery.cmake:2 (gtest_discover_tests_impl)

[0m
make[2]: *** [CMakeFiles/BasicTest.dir/build.make:104: BasicTest] Error 1
make[2]: *** Deleting file 'BasicTest'
make[1]: *** [CMakeFiles/Makefile2:208: CMakeFiles/BasicTest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zk79px3awmq1lhqg1p0i5c3ny0cw8sy7-source`

### Notify maintainers

@Bot-wxt1221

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565282
