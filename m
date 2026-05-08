From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] various: switch to python3Packages set #1
Date: Fri, 08 May 2026 16:00:51 +0000
Message-ID: <518115.c4407853466@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115#issuecomment-4407853466
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518115`
Commit: [`bdd87c0c691e70facae32674f4a39c843fc2e2fc`](https://github.com/NixOS/nixpkgs/commit/bdd87c0c691e70facae32674f4a39c843fc2e2fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdd87c0c691e70facae32674f4a39c843fc2e2fc..pull/518115/head))
Merge: [`16b4b33a4ceec0aab563dbb526431ba05358ec6b`](https://github.com/NixOS/nixpkgs/commit/16b4b33a4ceec0aab563dbb526431ba05358ec6b)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/25565204595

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
