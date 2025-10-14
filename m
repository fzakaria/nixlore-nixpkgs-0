From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlcheck: fix minimum cmake version, mark as broken on darwin
Date: Tue, 14 Oct 2025 15:09:54 +0000
Message-ID: <451899.c3402346206@nixpkgs.nixlore.dev>
In-Reply-To: <451899@nixpkgs.nixlore.dev>
References: <451899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451899#issuecomment-3402346206
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#451899](https://github.com/NixOS/nixpkgs/pull/451899)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451899`
Commit: [`dfc30953d4127c95f70f460beb62e84b8da712aa`](https://github.com/NixOS/nixpkgs/commit/dfc30953d4127c95f70f460beb62e84b8da712aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfc30953d4127c95f70f460beb62e84b8da712aa..pull/451899/head))
Merge: [`4a632da68500e6c9c2a9e8cfa28eb28c98d68d69`](https://github.com/NixOS/nixpkgs/commit/4a632da68500e6c9c2a9e8cfa28eb28c98d68d69)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18500821439

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlcheck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqlcheck

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sqlcheck

---

Error logs: `x86_64-darwin`

sqlcheck
<pre>In file included from /nix/build/nix-14269-3889298675/source/external/googletest/googletest/include/gtest/gtest.h:60:
In file included from /nix/build/nix-14269-3889298675/source/external/googletest/googletest/include/gtest/gtest-death-test.h:43:
In file included from /nix/build/nix-14269-3889298675/source/external/googletest/googletest/include/gtest/internal/gtest-death-test-internal.h:46:
In file included from /nix/build/nix-14269-3889298675/source/external/googletest/googletest/include/gtest/gtest-matchers.h:48:
/nix/build/nix-14269-3889298675/source/external/googletest/googletest/include/gtest/gtest-printers.h:473:35: error: implicit conversion from &#x27;char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Werror,-Wcharacter-conversion]
  473 |   PrintTo(ImplicitCast_&lt;char32_t&gt;(c), os);
      |           ~~~~~~~~~~~~~           ^
[ 15%] Building CXX object external/gflags/CMakeFiles/gflags_nothreads_static.dir/src/gflags_reporting.cc.o
1 error generated.
make[2]: *** [CMakeFiles/googletest.dir/build.make:79: CMakeFiles/googletest.dir/external/googletest/googletest/src/gtest-all.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1117: CMakeFiles/googletest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 19%] Building CXX object external/gflags/CMakeFiles/gflags_nothreads_static.dir/src/gflags_completions.cc.o
[ 23%] Building CXX object src/CMakeFiles/sqlcheck_library.dir/configuration.cpp.o
[ 26%] Building CXX object src/CMakeFiles/sqlcheck_library.dir/list.cpp.o
[ 30%] Linking CXX static library libgflags_nothreads.a
[ 30%] Built target gflags_nothreads_static
[ 34%] Linking CXX static library libsqlcheck_library.a
[ 34%] Built target sqlcheck_library
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sqlcheck

---

Error logs: `aarch64-darwin`

sqlcheck
<pre>In file included from /nix/build/nix-5470-692720133/source/external/googletest/googletest/include/gtest/gtest.h:60:
In file included from /nix/build/nix-5470-692720133/source/external/googletest/googletest/include/gtest/gtest-death-test.h:43:
In file included from /nix/build/nix-5470-692720133/source/external/googletest/googletest/include/gtest/internal/gtest-death-test-internal.h:46:
In file included from /nix/build/nix-5470-692720133/source/external/googletest/googletest/include/gtest/gtest-matchers.h:48:
/nix/build/nix-5470-692720133/source/external/googletest/googletest/include/gtest/gtest-printers.h:473:35: error: implicit conversion from &#x27;char16_t&#x27; to &#x27;char32_t&#x27; may change the meaning of the represented code unit [-Werror,-Wcharacter-conversion]
  473 |   PrintTo(ImplicitCast_&lt;char32_t&gt;(c), os);
      |           ~~~~~~~~~~~~~           ^
[ 15%] Building CXX object external/gflags/CMakeFiles/gflags_nothreads_static.dir/src/gflags_reporting.cc.o
1 error generated.
make[2]: *** [CMakeFiles/googletest.dir/build.make:79: CMakeFiles/googletest.dir/external/googletest/googletest/src/gtest-all.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1117: CMakeFiles/googletest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 19%] Building CXX object external/gflags/CMakeFiles/gflags_nothreads_static.dir/src/gflags_completions.cc.o
[ 23%] Building CXX object src/CMakeFiles/sqlcheck_library.dir/configuration.cpp.o
[ 26%] Building CXX object src/CMakeFiles/sqlcheck_library.dir/list.cpp.o
[ 30%] Linking CXX static library libgflags_nothreads.a
[ 30%] Built target gflags_nothreads_static
[ 34%] Linking CXX static library libsqlcheck_library.a
[ 34%] Built target sqlcheck_library
make: *** [Makefile:166: all] Error 2</pre>
