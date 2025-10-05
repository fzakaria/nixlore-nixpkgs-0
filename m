From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 17:49:41 +0000
Message-ID: <448907.c3369215334@nixpkgs.nixlore.dev>
In-Reply-To: <448907@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907#issuecomment-3369215334
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#448907](https://github.com/NixOS/nixpkgs/pull/448907)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448907`
Commit: [`fc4d955da706524e2bede8565da860e79dc803c1`](https://github.com/NixOS/nixpkgs/commit/fc4d955da706524e2bede8565da860e79dc803c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc4d955da706524e2bede8565da860e79dc803c1..pull/448907/head))
Merge: [`9b05bd20122092e78951dfa7dc510a49dff4b06e`](https://github.com/NixOS/nixpkgs/commit/9b05bd20122092e78951dfa7dc510a49dff4b06e)

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/18261947018

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hygg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hygg

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hygg

---

Error logs: `x86_64-darwin`

hygg
<pre>
---- test_stdin_processing stdout ----

thread &#x27;test_stdin_processing&#x27; panicked at hygg/tests/integration_test.rs:293:7:
hygg should have exited when stdout is not a TTY
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_txt_processing stdout ----

thread &#x27;test_txt_processing&#x27; panicked at hygg/tests/integration_test.rs:234:7:
hygg should have exited when stdout is not a TTY

failures:
    test_stdin_processing
    test_txt_processing

test result: FAILED. 4 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.33s

error: test failed, to rerun pass `-p hygg --test integration_test`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hygg
