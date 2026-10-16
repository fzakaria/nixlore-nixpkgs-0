From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Fri, 16 Oct 2026 08:34:01 +0000
Message-ID: <574509.c6211485469@nixpkgs.nixlore.dev>
In-Reply-To: <574509@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#issuecomment-6211485469
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574509`
Commit: `14d2383ce2cb0527f4b9f90fd766c951fd4f093f`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- atuin

---

atuin
<pre>test pty::cursor_reports_follow_output_order::split_5_9 ... ok(B
test pty::cursor_reports_follow_output_order::split_6_12 ... ok(B
test pty::cursor_reports_follow_output_order::split_2_1 ... ok(B
test filtered_commands_leave_no_captured_output ... FAILED(B

failures:

---- filtered_commands_leave_no_captured_output stdout ----

thread &#x27;filtered_commands_leave_no_captured_output&#x27; (35525757) panicked at crates/atuin/tests/e2e_capture.rs:142:9:
timed out waiting for the last command&#x27;s captured output; captured: []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    filtered_commands_leave_no_captured_output

test result: FAILED(B. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 30.99s

error: test failed, to rerun pass `-p atuin --test e2e_capture`</pre>
