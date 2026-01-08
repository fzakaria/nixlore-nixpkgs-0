From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: init at 0.6.5
Date: Thu, 08 Jan 2026 21:42:28 +0000
Message-ID: <475839.c3725961318@nixpkgs.nixlore.dev>
In-Reply-To: <475839@nixpkgs.nixlore.dev>
References: <475839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475839#issuecomment-3725961318
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475839`
Commit: [`a458376fcc5d74a97e37670b92ba3467b78d1a51`](https://github.com/NixOS/nixpkgs/commit/a458376fcc5d74a97e37670b92ba3467b78d1a51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a458376fcc5d74a97e37670b92ba3467b78d1a51..pull/475839/head))
Merge: [`766a53bfdb742e5265eaa703bd4fa5a405b704cb`](https://github.com/NixOS/nixpkgs/commit/766a53bfdb742e5265eaa703bd4fa5a405b704cb)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20832048730

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rgrc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rgrc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rgrc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rgrc

---

Error logs: `aarch64-darwin`

rgrc
<pre>
---- embed_configs_tests::test_cache_creation_failure_fallback stdout ----

thread &#x27;embed_configs_tests::test_cache_creation_failure_fallback&#x27; (53172) panicked at tests/lib_tests.rs:418:9:
Normal operation should work
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- cache_error_handling_tests::test_flush_cache_when_cache_dir_not_exists stdout ----

thread &#x27;cache_error_handling_tests::test_flush_cache_when_cache_dir_not_exists&#x27; (53171) panicked at tests/lib_tests.rs:562:13:
Cache directory should be created

failures:
    cache_error_handling_tests::test_flush_cache_when_cache_dir_not_exists
    embed_configs_tests::test_cache_creation_failure_fallback

test result: FAILED. 28 passed; 2 failed; 2 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `--test lib_tests`</pre>
