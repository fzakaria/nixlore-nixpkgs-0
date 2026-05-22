From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pimsync: 0.5.7 -> 0.5.9
Date: Fri, 22 May 2026 21:17:57 +0000
Message-ID: <518406.c4522755640@nixpkgs.nixlore.dev>
In-Reply-To: <518406@nixpkgs.nixlore.dev>
References: <518406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518406#issuecomment-4522755640
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Builds fine on `x86_64-darwin` locally (cannot reproduce the failure)

## `nixpkgs-review` result for [#518406](https://github.com/NixOS/nixpkgs/pull/518406)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518406`
Commit: [`7b0cf04001160c9201c64712ad33db9df93f9fd3`](https://github.com/NixOS/nixpkgs/commit/7b0cf04001160c9201c64712ad33db9df93f9fd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b0cf04001160c9201c64712ad33db9df93f9fd3..pull/518406/head))
Merge: [`d34856a29a6cf8ad37c0a7920387355cd23667d4`](https://github.com/NixOS/nixpkgs/commit/d34856a29a6cf8ad37c0a7920387355cd23667d4)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/26311167355

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pimsync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pimsync

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- pimsync

---

pimsync
<pre>     Running tests/test_unix_socket.rs (target/x86_64-apple-darwin/release/deps/test_unix_socket-483f428de48c67c3)

running 1 test
test sync_vdir_to_xandikos_via_unix_socket ... FAILED(B

failures:

---- sync_vdir_to_xandikos_via_unix_socket stdout ----

thread &#x27;sync_vdir_to_xandikos_via_unix_socket&#x27; (63512) panicked at tests/test_unix_socket.rs:44:13:
xandikos did not create socket at /nix/build/nix-9818-1812111124/.tmpiDmikU/xandikos.sock within 2s
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    sync_vdir_to_xandikos_via_unix_socket

test result: FAILED(B. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.08s

error: test failed, to rerun pass `--test test_unix_socket`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- pimsync
