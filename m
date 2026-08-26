From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diamond
Date: Wed, 26 Aug 2026 18:46:11 +0000
Message-ID: <556800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556800
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build 'nixpkgs/c387c74648bc14fb5ebdb72a1703a9ad64e03777#diamond'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343478281

### Relevant log output

```console
build flags: -j8 SHELL=/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash
[  0%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/swipe/banded_3frame_swipe.cpp.o
[  0%] Building CXX object CMakeFiles/arch_generic.dir/src/tools/benchmark.cpp.o
[  1%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/ungapped_simd.cpp.o
[  2%] Building CXX object CMakeFiles/arch_generic.dir/src/search/hamming/stage1_2.cpp.o
[  3%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/swipe/swipe_wrapper.cpp.o
[  3%] Building CXX object CMakeFiles/arch_neon.dir/src/dp/swipe/banded_3frame_swipe.cpp.o
[  3%] Building CXX object CMakeFiles/arch_generic.dir/src/masking/tantan.cpp.o
[  4%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/scan_diags.cpp.o
[  4%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/swipe/anchored_wrapper.cpp.o
[  5%] Building CXX object CMakeFiles/arch_generic.dir/src/dp/score_profile.cpp.o
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/banded_3frame_swipe.cpp:37:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/../dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/banded_3frame_swipe.cpp:37:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/../dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/tools/benchmark.cpp:38:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/swipe_wrapper.cpp:30:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/../dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
[  6%] Building CXX object CMakeFiles/arch_neon.dir/src/search/hamming/stage1_2.cpp.o
1 error generated.
make[2]: *** [CMakeFiles/arch_generic.dir/build.make:79: CMakeFiles/arch_generic.dir/src/dp/swipe/banded_3frame_swipe.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  7%] Building CXX object CMakeFiles/arch_neon.dir/src/tools/benchmark.cpp.o
1 error generated.
1 error generated.
make[2]: *** [CMakeFiles/arch_neon.dir/build.make:79: CMakeFiles/arch_neon.dir/src/dp/swipe/banded_3frame_swipe.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/arch_generic.dir/build.make:107: CMakeFiles/arch_generic.dir/src/tools/benchmark.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arch_generic.dir/build.make:121: CMakeFiles/arch_generic.dir/src/dp/swipe/swipe_wrapper.cpp.o] Error 1
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/anchored_wrapper.cpp:33:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/swipe/../dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
1 error generated.
make[2]: *** [CMakeFiles/arch_generic.dir/build.make:177: CMakeFiles/arch_generic.dir/src/dp/swipe/anchored_wrapper.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/arch_generic.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/tools/benchmark.cpp:38:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/dp/dp.h:41:
In file included from /nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/thread_pool.h:30:
/nix/var/nix/builds/nix-32362-1420919737/source/src/util/parallel/../log_stream.h:93:13: error: no member named 'uncaught_exception' in namespace 'std'; did you mean 'uncaught_exceptions'?
   93 |                 if (!std::uncaught_exception())
      |                           ^~~~~~~~~~~~~~~~~~
      |                           uncaught_exceptions
/nix/store/klydx0x6ay8islhglaxarjg4c6j2m8y3-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/operations.h:34:31: note: 'uncaught_exceptions' declared here
   34 | _LIBCPP_EXPORTED_FROM_ABI int uncaught_exceptions() _NOEXCEPT;
      |                               ^
1 error generated.
make[2]: *** [CMakeFiles/arch_neon.dir/build.make:107: CMakeFiles/arch_neon.dir/src/tools/benchmark.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:125: CMakeFiles/arch_neon.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```

### Additional context

Only impacts `aarch64-darwin` 

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/556800
