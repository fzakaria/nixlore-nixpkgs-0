From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.20.0 -> 0.20.1
Date: Tue, 02 Sep 2025 12:30:33 +0000
Message-ID: <439466.c3245123722@nixpkgs.nixlore.dev>
In-Reply-To: <439466@nixpkgs.nixlore.dev>
References: <439466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439466#issuecomment-3245123722
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439466`
Commit: [`12a1905020becd9bba10c33855bc8f42be4fd5f2`](https://github.com/NixOS/nixpkgs/commit/12a1905020becd9bba10c33855bc8f42be4fd5f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12a1905020becd9bba10c33855bc8f42be4fd5f2..pull/439466/head))
Merge: [`947c0eb7e94dbbb03e29274c0f8c8a0327132fc4`](https://github.com/NixOS/nixpkgs/commit/947c0eb7e94dbbb03e29274c0f8c8a0327132fc4)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17402655641

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- lychee
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.network
- tests.testers.lycheeLinkCheck.ok

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 4 packages built:

- lychee
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- lychee
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

---

Error logs: `x86_64-darwin`

lychee
<pre>test stats::tests::test_stats_is_empty ... ok
test verbosity::test::test_default_log_level ... ok
test verbosity::test::verify_app ... ok
test commands::check::tests::test_invalid_url ... FAILED

failures:

---- commands::check::tests::test_invalid_url stdout ----

thread &#x27;commands::check::tests::test_invalid_url&#x27; panicked at /nix/build/nix-build-lychee-0.20.1.drv-7493-2268552801/lychee-0.20.1-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::check::tests::test_invalid_url

test result: FAILED. 49 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p lychee --bin lychee`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- lychee
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

---

Error logs: `aarch64-darwin`

lychee
<pre>test verbosity::test::test_default_log_level ... ok
test parse::tests::test_parse_remap ... ok
test verbosity::test::verify_app ... ok
test commands::check::tests::test_invalid_url ... FAILED

failures:

---- commands::check::tests::test_invalid_url stdout ----

thread &#x27;commands::check::tests::test_invalid_url&#x27; panicked at /nix/build/nix-build-lychee-0.20.1.drv-5459-454562709/lychee-0.20.1-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::check::tests::test_invalid_url

test result: FAILED. 49 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p lychee --bin lychee`</pre>
