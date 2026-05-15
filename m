From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellshot: init at 0.6.2
Date: Fri, 15 May 2026 15:53:39 +0000
Message-ID: <520363.c4461261083@nixpkgs.nixlore.dev>
In-Reply-To: <520363@nixpkgs.nixlore.dev>
References: <520363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520363#issuecomment-4461261083
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520363`
Commit: [`24caf58eacd2e86758e2a16c6bffcd706ad344df`](https://github.com/NixOS/nixpkgs/commit/24caf58eacd2e86758e2a16c6bffcd706ad344df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24caf58eacd2e86758e2a16c6bffcd706ad344df..pull/520363/head))
Merge: [`07acf66d92d7e369573ebcda38324ce123b5a8d1`](https://github.com/NixOS/nixpkgs/commit/07acf66d92d7e369573ebcda38324ce123b5a8d1)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25926462323

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shellshot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shellshot

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shellshot

---

Error logs: `x86_64-darwin`

shellshot
<pre>test window_decoration::tests::test_all_window_decorations_command_line ... ok
test window_decoration::tests::test_all_window_decorations_draw ... ok
test pty_executor::tests::test_timeout ... ok
test pty_executor::utils::tests::test_with_timeout_triggers_kill ... FAILED

failures:

---- pty_executor::utils::tests::test_with_timeout_triggers_kill stdout ----

thread &#x27;pty_executor::utils::tests::test_with_timeout_triggers_kill&#x27; (104346) panicked at src/pty_executor/utils.rs:127:9:
Timeout should cut execution
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    pty_executor::utils::tests::test_with_timeout_triggers_kill

test result: FAILED. 97 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.78s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shellshot

---

Error logs: `aarch64-darwin`

shellshot
<pre>test window_decoration::tests::test_all_window_decorations_command_line ... ok
test window_decoration::tests::test_all_window_decorations_draw ... ok
test pty_executor::tests::test_timeout ... ok
test pty_executor::utils::tests::test_with_timeout_triggers_kill ... FAILED

failures:

---- pty_executor::utils::tests::test_with_timeout_triggers_kill stdout ----

thread &#x27;pty_executor::utils::tests::test_with_timeout_triggers_kill&#x27; (113078) panicked at src/pty_executor/utils.rs:127:9:
Timeout should cut execution
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    pty_executor::utils::tests::test_with_timeout_triggers_kill

test result: FAILED. 97 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.68s

error: test failed, to rerun pass `--lib`</pre>
