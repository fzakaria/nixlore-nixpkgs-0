From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xs: init at 0.11.0
Date: Tue, 17 Feb 2026 09:14:00 +0000
Message-ID: <491073.c3913251362@nixpkgs.nixlore.dev>
In-Reply-To: <491073@nixpkgs.nixlore.dev>
References: <491073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491073#issuecomment-3913251362
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491073`
Commit: [`62a19f4aa53e500099f8a88df29090c519c86d12`](https://github.com/NixOS/nixpkgs/commit/62a19f4aa53e500099f8a88df29090c519c86d12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62a19f4aa53e500099f8a88df29090c519c86d12..pull/491073/head))
Merge: [`954f39e8753ff7543262f35892fec03790b73df3`](https://github.com/NixOS/nixpkgs/commit/954f39e8753ff7543262f35892fec03790b73df3)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/22090563612

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xs

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- xs

---

Error logs: `x86_64-darwin`

xs
<pre>
---- test_eval_cat_streaming stdout ----

thread &#x27;test_eval_cat_streaming&#x27; (247198) panicked at tests/integration.rs:414:13:
Timeout waiting for sock file

---- test_eval_bytestream_behavior stdout ----

thread &#x27;test_eval_bytestream_behavior&#x27; (247197) panicked at tests/integration.rs:364:13:
Timeout waiting for sock file

failures:
    test_cat_sse_format
    test_eval_bytestream_behavior
    test_eval_cat_streaming

test result: FAILED(B. 8 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 10.43s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- xs
