From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fflas-ffpack: detect OpenMP
Date: Sun, 29 Mar 2026 18:51:07 +0000
Message-ID: <504738.c4150850988@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738#issuecomment-4150850988
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504738`
Commit: [`a3494e2f2132beaa3fc83bab4f542d96b9293428`](https://github.com/NixOS/nixpkgs/commit/a3494e2f2132beaa3fc83bab4f542d96b9293428) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3494e2f2132beaa3fc83bab4f542d96b9293428..pull/504738/head))
Merge: [`909abc430895c9743929bb6d80a12005f11780a3`](https://github.com/NixOS/nixpkgs/commit/909abc430895c9743929bb6d80a12005f11780a3)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/23713222157

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fflas-ffpack
- linbox
- sage
- sageWithDoc

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linbox
- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- fflas-ffpack

---

Error logs: `aarch64-linux`

linbox
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to linbox-use@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:2727: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/build/source/tests&#x27;
make[3]: *** [Makefile:2862: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/build/source/tests&#x27;
make[2]: *** [Makefile:3253: check-am] Error 2
make[2]: Leaving directory &#x27;/build/source/tests&#x27;
make[1]: *** [Makefile:2620: check-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source/tests&#x27;
make: *** [Makefile:597: check-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- fflas-ffpack
- linbox

---

Error logs: `x86_64-darwin`

fflas-ffpack
<pre>In file included from ../fflas-ffpack/fflas/fflas_simd/simd128.inl:100:
../fflas-ffpack/fflas/fflas_simd/simd128_float.inl:273:37: error: &#x27;__builtin_ia32_vpermilps&#x27; needs target feature avx
  273 |         __m128d t2 = _mm_castps_pd (_mm_permute_ps (b, 0xd8));
      |                                     ^
/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/resource-root/include/avxintrin.h:1128:12: note: expanded from macro &#x27;_mm_permute_ps&#x27;
 1128 |   ((__m128)__builtin_ia32_vpermilps((__v4sf)(__m128)(A), (int)(C)))
      |            ^
2 warnings and 6 errors generated.
make[4]: *** [Makefile:1334: test-simd.o] Error 1
make[4]: *** Waiting for unfinished jobs....
2 warnings generated.
2 warnings generated.
make[4]: Leaving directory &#x27;/nix/build/nix-5718-3758712857/source/tests&#x27;
make[3]: *** [Makefile:1626: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-5718-3758712857/source/tests&#x27;
make[2]: *** [Makefile:2017: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-5718-3758712857/source/tests&#x27;
make[1]: *** [Makefile:1384: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5718-3758712857/source/tests&#x27;
make: *** [Makefile:575: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- linbox
- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- fflas-ffpack

---

Error logs: `aarch64-darwin`

linbox
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to linbox-use@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:2727: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-4447-2132885916/source/tests&#x27;
make[3]: *** [Makefile:2862: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-4447-2132885916/source/tests&#x27;
make[2]: *** [Makefile:3253: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-4447-2132885916/source/tests&#x27;
make[1]: *** [Makefile:2620: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4447-2132885916/source/tests&#x27;
make: *** [Makefile:597: check-recursive] Error 1</pre>
