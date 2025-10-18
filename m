From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcards: init at 0-unstable-2025-10-11
Date: Sat, 18 Oct 2025 00:14:17 +0000
Message-ID: <453073.c3417552374@nixpkgs.nixlore.dev>
In-Reply-To: <453073@nixpkgs.nixlore.dev>
References: <453073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453073#issuecomment-3417552374
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453073`
Commit: [`b4b0a65f0d09603c07cb40b6eb9f1f0f6bfe055f`](https://github.com/NixOS/nixpkgs/commit/b4b0a65f0d09603c07cb40b6eb9f1f0f6bfe055f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b0a65f0d09603c07cb40b6eb9f1f0f6bfe055f..pull/453073/head))
Merge: [`4aed0d824688ac6c63ebaf303ca2fbd8c5f4f8a0`](https://github.com/NixOS/nixpkgs/commit/4aed0d824688ac6c63ebaf303ca2fbd8c5f4f8a0)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18607542296

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hashcards

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hashcards

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hashcards

---

Error logs: `x86_64-darwin`

hashcards
<pre>
---- cmd::drill::tests::test_undo_initial stdout ----

thread &#x27;cmd::drill::tests::test_undo_initial&#x27; panicked at src/cmd/drill/mod.rs:201:39:
called `Option::unwrap()` on a `None` value

failures:
    cmd::drill::tests::test_answer_without_reveal
    cmd::drill::tests::test_e2e
    cmd::drill::tests::test_end
    cmd::drill::tests::test_start_server_on_non_existent_directory
    cmd::drill::tests::test_start_server_with_no_cards_due
    cmd::drill::tests::test_undo
    cmd::drill::tests::test_undo_forgetting
    cmd::drill::tests::test_undo_initial

test result: FAILED. 86 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s

error: test failed, to rerun pass `--bin hashcards`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hashcards

---

Error logs: `aarch64-darwin`

hashcards
<pre>
---- cmd::drill::tests::test_undo_initial stdout ----

thread &#x27;cmd::drill::tests::test_undo_initial&#x27; panicked at src/cmd/drill/mod.rs:201:39:
called `Option::unwrap()` on a `None` value

failures:
    cmd::drill::tests::test_answer_without_reveal
    cmd::drill::tests::test_e2e
    cmd::drill::tests::test_end
    cmd::drill::tests::test_start_server_on_non_existent_directory
    cmd::drill::tests::test_start_server_with_no_cards_due
    cmd::drill::tests::test_undo
    cmd::drill::tests::test_undo_forgetting
    cmd::drill::tests::test_undo_initial

test result: FAILED. 86 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--bin hashcards`</pre>
