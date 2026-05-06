From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustus: fix build
Date: Wed, 06 May 2026 11:46:54 +0000
Message-ID: <517280.c4387605741@nixpkgs.nixlore.dev>
In-Reply-To: <517280@nixpkgs.nixlore.dev>
References: <517280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517280#issuecomment-4387605741
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517280`
Commit: [`e3b2054b1588d679d1b7bcbec47703a28c348d14`](https://github.com/NixOS/nixpkgs/commit/e3b2054b1588d679d1b7bcbec47703a28c348d14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3b2054b1588d679d1b7bcbec47703a28c348d14..pull/517280/head))
Merge: [`89ed3578a179aca8789280e12595b60575385532`](https://github.com/NixOS/nixpkgs/commit/89ed3578a179aca8789280e12595b60575385532)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25432123578

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rustus

---

Error logs: `x86_64-linux`

rustus
<pre>test utils::headers::tests::test_parse_header ... ok
test utils::headers::tests::test_parse_header_unknown_header ... ok
test utils::hashes::tests::test_wrong_checksum ... ok
test utils::headers::tests::test_parse_header_wrong_type ... ok

failures:

---- notifiers::impls::file_notifier::tests::success stdout ----

thread &#x27;notifiers::impls::file_notifier::tests::success&#x27; (15090) panicked at src/notifiers/impls/file_notifier.rs:91:14:
called `Result::unwrap()` on an `Err` value: StdError(Os { code: 26, kind: ExecutableFileBusy, message: &quot;Text file busy&quot; })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    notifiers::impls::file_notifier::tests::success

test result: FAILED. 74 passed; 1 failed; 0 ignored; 0 measured; 13 filtered out; finished in 0.03s

error: test failed, to rerun pass `--bin rustus`</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustus

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustus

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustus
