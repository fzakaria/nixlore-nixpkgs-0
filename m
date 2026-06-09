From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: 1.2.1 -> 2.0.0
Date: Tue, 09 Jun 2026 10:05:01 +0000
Message-ID: <529860.c4658661797@nixpkgs.nixlore.dev>
In-Reply-To: <529860@nixpkgs.nixlore.dev>
References: <529860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529860#issuecomment-4658661797
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529860`
Commit: `e36f944dec8040b19b4d6c7c2478f90e855eb5c0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- msedit

---

msedit
<pre>
---- buffer::tests::replace_one_zero_width stdout ----

thread &#x27;buffer::tests::replace_one_zero_width&#x27; (1816) panicked at crates/edit/src/buffer/mod.rs:3160:14:
called `Result::unwrap()` on an `Err` value: Error(0)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- buffer::tests::replace_all_zero_width stdout ----

thread &#x27;buffer::tests::replace_all_zero_width&#x27; (1815) panicked at crates/edit/src/buffer/mod.rs:3178:10:
called `Result::unwrap()` on an `Err` value: Error(0)

failures:
    buffer::tests::replace_all_zero_width
    buffer::tests::replace_one_zero_width

test result: FAILED. 40 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--lib`</pre>
