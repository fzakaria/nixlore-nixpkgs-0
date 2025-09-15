From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen: 6.2.2505 -> 6.2.2506
Date: Mon, 15 Sep 2025 09:20:35 +0000
Message-ID: <443094.c3291203731@nixpkgs.nixlore.dev>
In-Reply-To: <443094@nixpkgs.nixlore.dev>
References: <443094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443094#issuecomment-3291203731
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443094`
Commit: [`3773d635f3f041c60c9b877f05271c122aa3d82e`](https://github.com/NixOS/nixpkgs/commit/3773d635f3f041c60c9b877f05271c122aa3d82e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3773d635f3f041c60c9b877f05271c122aa3d82e..pull/443094/head))
Merge: [`e35878d491f59863007031268e517047a9d915e1`](https://github.com/NixOS/nixpkgs/commit/e35878d491f59863007031268e517047a9d915e1)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17727100983

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python312Packages.netgen-mesher

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- netgen (python313Packages.netgen-mesher)
- python312Packages.netgen-mesher

---

Error logs: `aarch64-linux`

netgen
<pre>In file included from /build/source/libsrc/core/simd_arm64.hpp:1:
/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/include/arm_neon.h:7881:23: note:   initializing argument 1 of &#x27;uint64x2_t vceqq_u64(uint64x2_t, uint64x2_t)&#x27;
 7881 | vceqq_u64 (uint64x2_t __a, uint64x2_t __b)
      |            ~~~~~~~~~~~^~~
/build/source/libsrc/core/simd_arm64.hpp: In function &#x27;ngcore::SIMD&lt;ngcore::mask64, 2&gt; ngcore::operator&gt;(SIMD&lt;long int, 2&gt;, SIMD&lt;long int, 2&gt;)&#x27;:
/build/source/libsrc/core/simd_arm64.hpp:80:21: error: could not convert &#x27;vcgtq_s64(a.ngcore::SIMD&lt;long int, 2&gt;::Data(), b.ngcore::SIMD&lt;long int, 2&gt;::Data())&#x27; from &#x27;uint64x2_t&#x27; to &#x27;ngcore::SIMD&lt;ngcore::mask64, 2&gt;&#x27;
   80 |     return vcgtq_s64(a.Data(), b.Data());
      |            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
      |                     |
      |                     uint64x2_t
make[2]: *** [CMakeFiles/nglib.dir/build.make:212: CMakeFiles/nglib.dir/libsrc/general/gzstream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/nglib.dir/build.make:226: CMakeFiles/nglib.dir/libsrc/general/hashtabl.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:695: CMakeFiles/nglib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 17%] Linking CXX static library libcatch_main.a
[ 17%] Built target catch_main
[ 18%] Linking CXX shared module pyngcore.cpython-313-aarch64-linux-gnu.so
[ 18%] Built target pyngcore
make: *** [Makefile:166: all] Error 2</pre>

python312Packages.netgen-mesher
<pre>In file included from /build/source/libsrc/core/simd_arm64.hpp:1:
/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/include/arm_neon.h:7881:23: note:   initializing argument 1 of &#x27;uint64x2_t vceqq_u64(uint64x2_t, uint64x2_t)&#x27;
 7881 | vceqq_u64 (uint64x2_t __a, uint64x2_t __b)
      |            ~~~~~~~~~~~^~~
/build/source/libsrc/core/simd_arm64.hpp: In function &#x27;ngcore::SIMD&lt;ngcore::mask64, 2&gt; ngcore::operator&gt;(SIMD&lt;long int, 2&gt;, SIMD&lt;long int, 2&gt;)&#x27;:
/build/source/libsrc/core/simd_arm64.hpp:80:21: error: could not convert &#x27;vcgtq_s64(a.ngcore::SIMD&lt;long int, 2&gt;::Data(), b.ngcore::SIMD&lt;long int, 2&gt;::Data())&#x27; from &#x27;uint64x2_t&#x27; to &#x27;ngcore::SIMD&lt;ngcore::mask64, 2&gt;&#x27;
   80 |     return vcgtq_s64(a.Data(), b.Data());
      |            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
      |                     |
      |                     uint64x2_t
make[2]: *** [CMakeFiles/nglib.dir/build.make:212: CMakeFiles/nglib.dir/libsrc/general/gzstream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/nglib.dir/build.make:226: CMakeFiles/nglib.dir/libsrc/general/hashtabl.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:695: CMakeFiles/nglib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 17%] Linking CXX static library libcatch_main.a
[ 17%] Built target catch_main
[ 18%] Linking CXX shared module pyngcore.cpython-312-aarch64-linux-gnu.so
[ 18%] Built target pyngcore
make: *** [Makefile:166: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python312Packages.netgen-mesher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python312Packages.netgen-mesher
