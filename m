From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] uutils-coreutils: 0.0.30 -> 0.2.2; add matthiasbeyer as maintainer
Date: Wed, 17 Sep 2025 11:32:12 +0000
Message-ID: <442707.c3302567084@nixpkgs.nixlore.dev>
In-Reply-To: <442707@nixpkgs.nixlore.dev>
References: <442707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442707#issuecomment-3302567084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442707`
Commit: [`cb5a00d30327b7cb1a6a4aaf680c6358c09a1471`](https://github.com/NixOS/nixpkgs/commit/cb5a00d30327b7cb1a6a4aaf680c6358c09a1471) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb5a00d30327b7cb1a6a4aaf680c6358c09a1471..pull/442707/head))
Merge: [`46f0d0dd60d1ec40641ef237b88b87b599690c65`](https://github.com/NixOS/nixpkgs/commit/46f0d0dd60d1ec40641ef237b88b87b599690c65)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17790585301

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 6 packages built:

- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

Error logs: `x86_64-darwin`

gleam
<pre>thread &#x27;tests::echo::echo_tuple&#x27; panicked at /nix/build/nix-build-gleam-1.11.1.drv-13873-1023432658/gleam-1.11.1-vendor/insta-1.41.1/src/runtime.rs:721:13:
snapshot assertion for &#x27;echo_tuple&#x27; failed in line 186. Result does not match previous snapshot in allow-duplicates block.

failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_string
    tests::echo::echo_tuple

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 14.08s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- elmPackages.elm-coverage
- elmPackages.elm-instrument
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json
- haskell.compiler.ghc810 (haskell.compiler.ghc8107)
- haskell.compiler.ghc810.doc (haskell.compiler.ghc8107.doc)
- haskell.compiler.ghc90 (haskell.compiler.ghc902)
- haskell.compiler.ghc90.doc (haskell.compiler.ghc902.doc)
- haskell.compiler.ghc92 (haskell.compiler.ghc928)
- haskell.compiler.ghc92.doc (haskell.compiler.ghc928.doc)
- haskell.compiler.integer-simple.ghc810 (haskell.compiler.integer-simple.ghc8107)
- haskell.compiler.integer-simple.ghc810.doc (haskell.compiler.integer-simple.ghc8107.doc)
- haskell.compiler.native-bignum.ghc90 (haskell.compiler.native-bignum.ghc902)
- haskell.compiler.native-bignum.ghc90.doc (haskell.compiler.native-bignum.ghc902.doc)
- haskell.compiler.native-bignum.ghc92 (haskell.compiler.native-bignum.ghc928)
- haskell.compiler.native-bignum.ghc92.doc (haskell.compiler.native-bignum.ghc928.doc)

  :white_check_mark: 9 packages built:

- bun
- gleam
- haskell.compiler.ghc8107Binary
- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

Error logs: `aarch64-darwin`

haskell.compiler.ghc810
<pre>
includes/stg/SMP.h:472:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      472 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
          |                                      ^
          |                                       void
    |
472 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
    |                                      ^

includes/stg/SMP.h:473:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      473 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
          |                                      ^
          |                                       void
    |
473 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
    |                                      ^
3 warnings generated.
make: *** [Makefile:128: all] Error 2</pre>

haskell.compiler.ghc92
<pre>
includes/stg/SMP.h:499:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
          |                                      ^
          |                                       void
    |
499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
    |                                      ^

includes/stg/SMP.h:500:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
          |                                      ^
          |                                       void
    |
500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
    |                                      ^
3 warnings generated.
make: *** [Makefile:128: all] Error 2</pre>
