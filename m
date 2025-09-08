From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.1
Date: Mon, 08 Sep 2025 18:45:14 +0000
Message-ID: <440990.c3267487670@nixpkgs.nixlore.dev>
In-Reply-To: <440990@nixpkgs.nixlore.dev>
References: <440990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440990#issuecomment-3267487670
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440990`
Commit: `e4131327475501ef6a89307a826c4f013b58ff2c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openobserve

---

Error logs: `x86_64-linux`

openobserve
<pre>
---- service::users::tests::test_create_new_user stdout ----
Error creating user: Failed to add user to org: DbError# SeaORMError# Execution Error: error returned from database: (code: 787) FOREIGN KEY constraint failed

thread &#x27;service::users::tests::test_create_new_user&#x27; panicked at src/service/users.rs:1422:9:
assertion failed: result.is_ok()

---- service::users::tests::test_create_root_user_if_not_exists stdout ----

thread &#x27;service::users::tests::test_create_root_user_if_not_exists&#x27; panicked at src/service/users.rs:1502:9:
assertion failed: result.is_ok()

failures:
    service::users::tests::test_create_new_user
    service::users::tests::test_create_root_user_if_not_exists

test result: FAILED. 1738 passed; 2 failed; 5 ignored; 0 measured; 2 filtered out; finished in 1.08s

error: test failed, to rerun pass `--lib`</pre>
