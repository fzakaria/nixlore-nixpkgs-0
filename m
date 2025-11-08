From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ac-library: fix darwin build
Date: Sat, 08 Nov 2025 22:17:02 +0000
Message-ID: <459860.r3438892032@nixpkgs.nixlore.dev>
In-Reply-To: <459860@nixpkgs.nixlore.dev>
References: <459860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459860#pullrequestreview-3438892032
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#459860](https://github.com/NixOS/nixpkgs/pull/459860)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459860`
Commit: [`afd4343cadc0088ef89379347634f2745de87d53`](https://github.com/NixOS/nixpkgs/commit/afd4343cadc0088ef89379347634f2745de87d53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afd4343cadc0088ef89379347634f2745de87d53..pull/459860/head))
Merge: [`44ed51a7d23fc9cfb745091e5b7b134bf6dcf314`](https://github.com/NixOS/nixpkgs/commit/44ed51a7d23fc9cfb745091e5b7b134bf6dcf314)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/19199067078

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ac-library
- ac-library.dev

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ac-library
- ac-library.dev

---

Error logs: `aarch64-linux`

ac-library
<pre>cc1plus: note: unrecognized command-line option &#x27;-Wno-character-conversion&#x27; may have been intended to silence earlier diagnostics
[ 68%] Linking CXX executable ConvolutionTest
[ 68%] Built target ConvolutionTest
[ 70%] Building CXX object CMakeFiles/MaxflowTest.dir/maxflow_test.cpp.o
[ 72%] Linking CXX executable MaxflowTest
[ 72%] Built target MaxflowTest
[ 75%] Building CXX object CMakeFiles/MincostflowTest.dir/mincostflow_test.cpp.o
[ 77%] Linking CXX executable MincostflowTest
[ 77%] Built target MincostflowTest
[ 79%] Building CXX object CMakeFiles/BitTest.dir/bit_test.cpp.o
[ 81%] Linking CXX executable BitTest
[ 81%] Built target BitTest
[ 84%] Building CXX object CMakeFiles/TypeTraitsTest.dir/type_traits_test.cpp.o
/build/source/test/unittest/type_traits_test.cpp:47:70: error: static assertion failed
   47 | static_assert(is_same&lt;unsigned char, internal::to_unsigned_t&lt;char&gt;&gt;::value, &quot;&quot;);
      |               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
cc1plus: note: unrecognized command-line option &#x27;-Wno-character-conversion&#x27; may have been intended to silence earlier diagnostics
make[2]: *** [CMakeFiles/TypeTraitsTest.dir/build.make:79: CMakeFiles/TypeTraitsTest.dir/type_traits_test.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:736: CMakeFiles/TypeTraitsTest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ac-library
- ac-library.dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ac-library
- ac-library.dev
