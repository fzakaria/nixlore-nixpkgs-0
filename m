From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.9.1 -> 0.9.3
Date: Wed, 20 May 2026 16:15:50 +0000
Message-ID: <513701.c4500377486@nixpkgs.nixlore.dev>
In-Reply-To: <513701@nixpkgs.nixlore.dev>
References: <513701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513701#issuecomment-4500377486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513701`
Commit: [`04c94fd20625ee0a0f3d5eaea8382594227f91d8`](https://github.com/NixOS/nixpkgs/commit/04c94fd20625ee0a0f3d5eaea8382594227f91d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04c94fd20625ee0a0f3d5eaea8382594227f91d8..pull/513701/head))
Merge: [`55e336ec509c63fc34aa265f6a90922317de613b`](https://github.com/NixOS/nixpkgs/commit/55e336ec509c63fc34aa265f6a90922317de613b)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26173378763

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gurk-rs

---

gurk-rs
<pre>        PASS [   0.007s] gurk ui::draw::tests::test_display_text_and_attachment_message
        PASS [   0.007s] gurk ui::draw::tests::test_display_unread_messages_division
        PASS [   0.099s] gurk util::tests::test_is_phone_number
        PASS [   0.249s] gurk storage::sql::storage::tests::test_sqlite_created_encrypted_with_passphrase
     SIGSEGV [   0.507s] gurk storage::sql::encrypt::tests::test_encrypt_unencrypted
  stdout ---

    running 1 test
    test storage::sql::encrypt::tests::test_encrypt_unencrypted ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 54 filtered out; finished in 0.41s

    (test aborted with signal 11: SIGSEGV)

  Cancelling due to test failure:
------------
     Summary [   0.577s] 54 tests run: 53 passed, 1 failed, 1 skipped
     SIGSEGV [   0.507s] gurk storage::sql::encrypt::tests::test_encrypt_unencrypted
error: test run failed</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gurk-rs
