From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-rs: 0.4.1 -> 0.5.3
Date: Fri, 29 May 2026 14:40:45 +0000
Message-ID: <525580.c4576402439@nixpkgs.nixlore.dev>
In-Reply-To: <525580@nixpkgs.nixlore.dev>
References: <525580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525580#issuecomment-4576402439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525580`
Commit: [`c0834e28bd999a8009466f4ff813a1458d0475e6`](https://github.com/NixOS/nixpkgs/commit/c0834e28bd999a8009466f4ff813a1458d0475e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0834e28bd999a8009466f4ff813a1458d0475e6..pull/525580/head))
Merge: [`1912b08f3236204dc6bc622def5315f7e53f0d5c`](https://github.com/NixOS/nixpkgs/commit/1912b08f3236204dc6bc622def5315f7e53f0d5c)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26643300539

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixfmt-rs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixfmt-rs

---

nixfmt-rs
<pre>test verify_flag_is_accepted ... ok
test version_flags ... ok
test indent_flag_changes_indentation ... ok
test width_flag_forces_multiline ... ok

failures:

---- message_format_rejects_unknown_value stdout ----

thread &#x27;message_format_rejects_unknown_value&#x27; (1979) panicked at tests/cli.rs:25:61:
called `Result::unwrap()` on an `Err` value: Os { code: 32, kind: BrokenPipe, message: &quot;Broken pipe&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    message_format_rejects_unknown_value

test result: FAILED. 25 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test cli`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixfmt-rs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixfmt-rs
