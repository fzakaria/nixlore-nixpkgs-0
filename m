From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bender: 0.28.2 -> 0.31.0
Date: Sun, 19 Apr 2026 18:11:49 +0000
Message-ID: <511264.c4276511195@nixpkgs.nixlore.dev>
In-Reply-To: <511264@nixpkgs.nixlore.dev>
References: <511264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511264#issuecomment-4276511195
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511264`
Commit: `391192e9ab86f00a4e6cce3760e49ed3fed0e806`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bender

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bender

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- bender

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- bender

---

Error logs: `aarch64-linux`

bender
<pre>test progress::tests::test_parsing_resolving_deltas_done ... ok
test progress::tests::test_parsing_submodule_end ... ok
test progress::tests::test_parsing_error ... ok

failures:

---- diagnostic::tests::test_deduplication_logic stdout ----
warning[W21]: No revision found in lock file for git dependency example_pkg.

thread &#x27;diagnostic::tests::test_deduplication_logic&#x27; (3867) panicked at src/diagnostic.rs:476:13:
assertion failed: emitted.contains(&amp;warn1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    diagnostic::tests::test_deduplication_logic

test result: FAILED. 18 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--lib`</pre>
