From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: disable flaky AsyncFileWriter.discard test
Date: Thu, 23 Apr 2026 16:42:23 +0000
Message-ID: <512802.c4306171872@nixpkgs.nixlore.dev>
In-Reply-To: <512802@nixpkgs.nixlore.dev>
References: <512802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512802#issuecomment-4306171872
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512802`
Commit: [`47856f732338aef177fe58b9487ed7d4c54ce2e7`](https://github.com/NixOS/nixpkgs/commit/47856f732338aef177fe58b9487ed7d4c54ce2e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47856f732338aef177fe58b9487ed7d4c54ce2e7..pull/512802/head))
Merge: [`712bb5f2e15ca47ef8dea11fb46b1fffa04abc1e`](https://github.com/NixOS/nixpkgs/commit/712bb5f2e15ca47ef8dea11fb46b1fffa04abc1e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24842037655

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wdt

  :white_check_mark: 22 packages built:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

---

Error logs: `x86_64-linux`

wdt
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:128 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 22 packages failed to build:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

---

Error logs: `x86_64-darwin`

folly
<pre>[807/1314] Building CXX object CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o
FAILED: [code=1] CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o
/nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CHRONO_DYN_LINK -DBOOST_CHRONO_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DFMT_SHARED -DFOLLY_XLOG_STRIP_PREFIXES=\&quot;/nix/build/nix-6993-1669786614/source:/nix/build/nix-6993-1669786614/source/build\&quot; -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GFLAGS -DGLOG_USE_GLOG_EXPORT -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -D_GNU_SOURCE -D_REENTRANT -I/nix/build/nix-6993-1669786614/source -I/nix/build/nix-6993-1669786614/source/build -I/nix/store/w8zp3z6j9nqpjvy29dsxchxxx89s0z61-libiberty-15.2.0-dev/include/libiberty -O3 -DNDEBUG -g -Wall -Wextra -O3 -std=gnu++20 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -g -finput-charset=UTF-8 -fsigned-char -Wall -Wno-deprecated -Wno-deprecated-declarations -Wno-sign-compare -Wno-unused -Wuninitialized -Wunused-label -Wunused-result -Wno-noexcept-type -Wno-nullability-completeness -Wno-inconsistent-missing-override -faligned-new -fopenmp -MD -MT CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -MF CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o.d -o CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -c /nix/build/nix-6993-1669786614/source/folly/test/MemsetBenchmark.cpp
/nix/build/nix-6993-1669786614/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(&quot;.align 64\n&quot;);
      |                    ^
&lt;inline asm&gt;:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
/nix/build/nix-6993-1669786614/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(&quot;.align 64\n&quot;);
      |                    ^
&lt;inline asm&gt;:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
error: cannot encode offset of relocations; object file too large
3 errors generated.
[808/1314] Building CXX object CMakeFiles/move_wrapper_test.dir/folly/test/MoveWrapperTest.cpp.o
[809/1314] Building CXX object CMakeFiles/memory_test.dir/folly/test/MemoryTest.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 22 packages failed to build:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

---

Error logs: `aarch64-darwin`

folly
<pre>          Start 3579: singleton_thread_local_test.SingletonThreadLocalTest.Reused
3558/3561 Test #3577: singleton_thread_local_test.SingletonThreadLocalTest.AccessAfterFastPathDestruction ......................................   Passed    0.03 sec
          Start 3580: singleton_thread_local_test.SingletonThreadLocalTest.AccessAllThreads
3559/3561 Test #3578: singleton_thread_local_test.ThreadLocal.DependencyTest ...................................................................   Passed    0.03 sec
3560/3561 Test #3579: singleton_thread_local_test.SingletonThreadLocalTest.Reused ..............................................................   Passed    0.03 sec
3561/3561 Test #3580: singleton_thread_local_test.SingletonThreadLocalTest.AccessAllThreads ....................................................   Passed    0.03 sec

99% tests passed, 1 tests failed out of 3559

Total Test time (real) =  85.17 sec

The following tests did not run:
	 15 - algorithm_simd_contains_test.ContainsTestSpeicalCases.AsanShouldDetectInvalidRange (Skipped)
	1401 - gen_base_test.Gen.Guardthroughbuffers (Disabled)
	2366 - atomic_unordered_map_test.AtomicUnorderedInsertMap.MegaMap (Disabled)
	2655 - fbstring_test.FBString.testFixedBugsD4355440 (Skipped)

The following tests FAILED:
	2639 - fbstring_test.FBString.testAllClauses (SIGTRAP)
Errors while running CTest</pre>
