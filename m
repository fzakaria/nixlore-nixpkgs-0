From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] term39: 1.5.1 -> 1.6.0, add darwin support
Date: Wed, 16 Sep 2026 22:36:59 +0000
Message-ID: <562914.c5705549345@nixpkgs.nixlore.dev>
In-Reply-To: <562914@nixpkgs.nixlore.dev>
References: <562914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562914#issuecomment-5705549345
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562914`
Commit: `221e08b61d675bf9167f4115f1ddfe877a08e13f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- term39

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- term39

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- term39

---

term39
<pre>test utils::fuzzy_matcher::tests::test_exact_match ... ok
test utils::fuzzy_matcher::tests::test_fuzzy_match ... ok
test utils::fuzzy_matcher::tests::test_no_match ... ok
test utils::fuzzy_matcher::tests::test_prefix_match ... ok

failures:

---- lockscreen::auth::macos_auth::tests::test_macos_available stdout ----

thread &#x27;lockscreen::auth::macos_auth::tests::test_macos_available&#x27; (12904428) panicked at src/lockscreen/auth/macos_auth.rs:65:13:
assertion failed: auth.is_available()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    lockscreen::auth::macos_auth::tests::test_macos_available

test result: FAILED. 40 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin term39`</pre>
