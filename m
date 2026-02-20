From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.17 -> 0.0.18
Date: Fri, 20 Feb 2026 23:57:48 +0000
Message-ID: <492602.c3937695513@nixpkgs.nixlore.dev>
In-Reply-To: <492602@nixpkgs.nixlore.dev>
References: <492602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492602#issuecomment-3937695513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492602`
Commit: `0ddab5584cbc23c65a2d3d49c4f522e05f0cbfec`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ty

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ty

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ty

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ty

---

Error logs: `x86_64-linux`

ty
<pre>test panicked:

functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)

  crates/ty_python_semantic/resources/mdtest/generics/pep695/functions.md:529 unmatched assertion: revealed: Literal[1]
  crates/ty_python_semantic/resources/mdtest/generics/pep695/functions.md:529 unexpected error: 13 [revealed-type] &quot;Revealed type: `Unknown`&quot;

To rerun this specific test, set the environment variable: MDTEST_TEST_FILTER=&#x27;functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)&#x27;
MDTEST_TEST_FILTER=&#x27;functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)&#x27; cargo test -p ty_python_semantic --test mdtest -- generics/pep695/functions.md

--------------------------------------------------

failures:
    mdtest::generics/pep695/functions.md

test result: FAILED. 324 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.13s

error: test failed, to rerun pass `-p ty_python_semantic --test mdtest`</pre>

---

Error logs: `aarch64-linux`

ty
<pre>test panicked:

functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)

  crates/ty_python_semantic/resources/mdtest/generics/pep695/functions.md:529 unmatched assertion: revealed: Literal[1]
  crates/ty_python_semantic/resources/mdtest/generics/pep695/functions.md:529 unexpected error: 13 [revealed-type] &quot;Revealed type: `Unknown`&quot;

To rerun this specific test, set the environment variable: MDTEST_TEST_FILTER=&#x27;functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)&#x27;
MDTEST_TEST_FILTER=&#x27;functions.md - Generic functions: P… - Passing generic func… (b4125f59fbea016e)&#x27; cargo test -p ty_python_semantic --test mdtest -- generics/pep695/functions.md

--------------------------------------------------

failures:
    mdtest::generics/pep695/functions.md

test result: FAILED. 324 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.32s

error: test failed, to rerun pass `-p ty_python_semantic --test mdtest`</pre>
