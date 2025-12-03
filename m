From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.1-alpha.29 -> 0.0.1-alpha.31
Date: Wed, 03 Dec 2025 19:39:42 +0000
Message-ID: <467553.c3608531441@nixpkgs.nixlore.dev>
In-Reply-To: <467553@nixpkgs.nixlore.dev>
References: <467553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467553#issuecomment-3608531441
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467553`
Commit: `42d3faee36f24511df84165f1386951b64adc176`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ty

---

Error logs: `aarch64-darwin`

ty
<pre>  crates/ty_python_semantic/resources/mdtest/generics/specialize_constrained.md:199 unmatched assertion: revealed: ty_extensions.Specialization[T@constrained_by_gradual = Base]
  crates/ty_python_semantic/resources/mdtest/generics/specialize_constrained.md:199 unexpected error: 17 [revealed-type] "Revealed type: `ty_extensions.Specialization[T@constrained_by_gradual = object]`"

To rerun this specific test, set the environment variable: MDTEST_TEST_FILTER='specialize_constrain… - Creating a specializ… - Constrained typevar (23c2daffe4f76bb3)'
MDTEST_TEST_FILTER='specialize_constrain… - Creating a specializ… - Constrained typevar (23c2daffe4f76bb3)' cargo test -p ty_python_semantic --test mdtest -- mdtest__generics_specialize_constrained

--------------------------------------------------

thread 'mdtest__generics_specialize_constrained' (7216301) panicked at crates/ty_test/src/lib.rs:152:5:
Some tests failed.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    mdtest__generics_specialize_constrained

test result: FAILED(B. 290 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.04s

error: test failed, to rerun pass `-p ty_python_semantic --test mdtest`</pre>
