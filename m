From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xs: init at 0.11.0
Date: Sat, 07 Mar 2026 18:25:53 +0000
Message-ID: <491073.c4017071167@nixpkgs.nixlore.dev>
In-Reply-To: <491073@nixpkgs.nixlore.dev>
References: <491073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491073#issuecomment-4017071167
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491073`
Commit: [`b12a61e1c15b94d44714efc2f98d4fa9d33c1bae`](https://github.com/NixOS/nixpkgs/commit/b12a61e1c15b94d44714efc2f98d4fa9d33c1bae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b12a61e1c15b94d44714efc2f98d4fa9d33c1bae..pull/491073/head))
Merge: [`7a5baf5d48385b9f5df75686454acfba3705213f`](https://github.com/NixOS/nixpkgs/commit/7a5baf5d48385b9f5df75686454acfba3705213f)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/22803656040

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
---- test_cat_sse_format stdout ----

thread &#x27;test_cat_sse_format&#x27; (522150) panicked at tests/integration.rs:121:13:
Timeout waiting for sock file

---- test_eval_cat_streaming stdout ----

thread &#x27;test_eval_cat_streaming&#x27; (522152) panicked at tests/integration.rs:414:13:
Timeout waiting for sock file

failures:
    test_cat_sse_format
    test_eval_bytestream_behavior
    test_eval_cat_streaming

test result: FAILED(B. 8 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 11.71s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- xs
