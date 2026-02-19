From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semtools: 1.2.0 -> 3.0.0
Date: Thu, 19 Feb 2026 00:47:20 +0000
Message-ID: <450848.c3924053188@nixpkgs.nixlore.dev>
In-Reply-To: <450848@nixpkgs.nixlore.dev>
References: <450848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450848#issuecomment-3924053188
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450848`
Commit: [`efc7ee9aa885209710a45730f94bcf4095ae55ed`](https://github.com/NixOS/nixpkgs/commit/efc7ee9aa885209710a45730f94bcf4095ae55ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efc7ee9aa885209710a45730f94bcf4095ae55ed..pull/450848/head))
Merge: [`3ea544aae6de28eb1b0670147aa4ed888582b7fd`](https://github.com/NixOS/nixpkgs/commit/3ea544aae6de28eb1b0670147aa4ed888582b7fd)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22162123085

---
### `x86_64-linux`

  :x: 1 package failed to build:

- semtools

---

Error logs: `x86_64-linux`

semtools
<pre>test workspace::tests::test_workspace_set_and_get_active ... ok
test workspace::store::tests::test_upsert_documents_and_stats ... ok
test workspace::store::tests::test_delete_documents ... ok
test workspace::store::tests::test_upsert_replaces_existing ... ok

failures:

---- workspace::tests::test_workspace_save_and_open stdout ----

thread &#x27;workspace::tests::test_workspace_save_and_open&#x27; (15253) panicked at src/workspace/mod.rs:225:26:
Failed to save workspace: Permission denied (os error 13)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    workspace::tests::test_workspace_save_and_open

test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- semtools

---

Error logs: `aarch64-linux`

semtools
<pre>test workspace::tests::test_workspace_set_and_get_active ... ok
test workspace::store::tests::test_upsert_documents_and_stats ... ok
test workspace::store::tests::test_delete_documents ... ok
test workspace::store::tests::test_upsert_replaces_existing ... ok

failures:

---- workspace::tests::test_workspace_save_and_open stdout ----

thread &#x27;workspace::tests::test_workspace_save_and_open&#x27; (15184) panicked at src/workspace/mod.rs:225:26:
Failed to save workspace: Permission denied (os error 13)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    workspace::tests::test_workspace_save_and_open

test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--lib`</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- semtools

---

Error logs: `x86_64-darwin`

semtools
<pre>test workspace::tests::test_workspace_save_and_open ... FAILED(B
test workspace::tests::test_workspace_set_and_get_active ... ok(B
test workspace::store::tests::test_upsert_replaces_existing ... ok(B
test workspace::store::tests::test_upsert_documents_and_stats ... ok(B

failures:

---- workspace::tests::test_workspace_save_and_open stdout ----

thread &#x27;workspace::tests::test_workspace_save_and_open&#x27; (238424) panicked at src/workspace/mod.rs:225:26:
Failed to save workspace: Read-only file system (os error 30)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    workspace::tests::test_workspace_save_and_open

test result: FAILED(B. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.09s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- semtools

---

Error logs: `aarch64-darwin`

semtools
<pre>test workspace::tests::test_workspace_save_and_open ... FAILED(B
test workspace::tests::test_workspace_set_and_get_active ... ok(B
test workspace::store::tests::test_upsert_documents_and_stats ... ok(B
test workspace::store::tests::test_upsert_replaces_existing ... ok(B

failures:

---- workspace::tests::test_workspace_save_and_open stdout ----

thread &#x27;workspace::tests::test_workspace_save_and_open&#x27; (126206) panicked at src/workspace/mod.rs:225:26:
Failed to save workspace: Read-only file system (os error 30)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    workspace::tests::test_workspace_save_and_open

test result: FAILED(B. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.06s

error: test failed, to rerun pass `--lib`</pre>
