From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gg-jj:_0.29.0_=E2=86=92_0.37.2?=
Date: Mon, 02 Feb 2026 17:28:28 +0000
Message-ID: <486321.c3836640987@nixpkgs.nixlore.dev>
In-Reply-To: <486321@nixpkgs.nixlore.dev>
References: <486321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486321#issuecomment-3836640987
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#486321](https://github.com/NixOS/nixpkgs/pull/486321)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486321`
Commit: [`67cd4f0b5d9bd2326da84bf074f69149a90c9f38`](https://github.com/NixOS/nixpkgs/commit/67cd4f0b5d9bd2326da84bf074f69149a90c9f38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67cd4f0b5d9bd2326da84bf074f69149a90c9f38..pull/486321/head))
Merge: [`175069d3644ca8bf42a1b6df9137d79931e45a67`](https://github.com/NixOS/nixpkgs/commit/175069d3644ca8bf42a1b6df9137d79931e45a67)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21598673010

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gg-jj

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gg-jj

---

Error logs: `x86_64-darwin`

gg-jj
<pre>test worker::tests::snapshot_updates_wc_if_changed ... ok
test worker::tests::transaction_snapshot_path_is_visible ... ok
test worker::tests::transaction_updates_wc_if_snapshot ... ok
test worker::tests::wc_path_is_visible ... ok

failures:

---- web::tests::integration_test stdout ----

thread &#x27;web::tests::integration_test&#x27; (204100) panicked at /nix/build/nix-7280-2665518870/gg-0.37.2-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    web::tests::integration_test

test result: FAILED. 116 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.19s

error: test failed, to rerun pass `--bin gg`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gg-jj

---

Error logs: `aarch64-darwin`

gg-jj
<pre>test worker::tests::session::reload_repo ... ok
test worker::tests::transaction_updates_wc_if_snapshot ... ok
test worker::tests::transaction_snapshot_path_is_visible ... ok
test worker::tests::wc_path_is_visible ... ok

failures:

---- web::tests::integration_test stdout ----

thread &#x27;web::tests::integration_test&#x27; (113437) panicked at /nix/build/nix-3426-593727216/gg-0.37.2-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    web::tests::integration_test

test result: FAILED. 116 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.97s

error: test failed, to rerun pass `--bin gg`</pre>
