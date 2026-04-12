From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Sun, 12 Apr 2026 11:49:04 +0000
Message-ID: <509106.c4231439923@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4231439923
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509106`
Commit: [`43154d576d2e25b2a1c0c459e480f8b826c41392`](https://github.com/NixOS/nixpkgs/commit/43154d576d2e25b2a1c0c459e480f8b826c41392) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43154d576d2e25b2a1c0c459e480f8b826c41392..pull/509106/head))
Merge: [`801e37bfc6e606a379a4cb24bd217f5fad3cbb37`](https://github.com/NixOS/nixpkgs/commit/801e37bfc6e606a379a4cb24bd217f5fad3cbb37)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24305636147

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `x86_64-darwin`

nono
<pre>test update_check::tests::test_state_roundtrip ... ok
test update_check::tests::test_state_roundtrip_no_cached ... ok
test update_check::tests::test_update_info_deserialize ... ok
test trust_scan::tests::multi_subject_untrusted_publisher_blocks ... ok

failures:

---- profile::builtin::tests::test_all_profiles_signal_mode_resolves stdout ----

thread &#x27;profile::builtin::tests::test_all_profiles_signal_mode_resolves&#x27; (120519) panicked at crates/nono-cli/src/profile/builtin.rs:372:37:
profile &#x27;claude-code&#x27; should build caps: Failed to canonicalize path /home/nono-test/.claude: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    profile::builtin::tests::test_all_profiles_signal_mode_resolves

test result: FAILED. 664 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.40s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>test update_check::tests::test_state_roundtrip_no_cached ... ok
test update_check::tests::test_update_info_deserialize ... ok
test trust_scan::tests::multi_subject_untrusted_publisher_blocks ... ok
test pty_proxy::tests::write_all_fd_retries_after_would_block ... ok

failures:

---- profile::builtin::tests::test_all_profiles_signal_mode_resolves stdout ----

thread &#x27;profile::builtin::tests::test_all_profiles_signal_mode_resolves&#x27; (154980) panicked at crates/nono-cli/src/profile/builtin.rs:372:37:
profile &#x27;claude-code&#x27; should build caps: Failed to canonicalize path /home/nono-test/.claude: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    profile::builtin::tests::test_all_profiles_signal_mode_resolves

test result: FAILED. 664 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.23s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>
