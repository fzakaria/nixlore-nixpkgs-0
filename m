From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rustical:_0.12.15_=E2=86=92_0.12.17;_add_nix-up?= =?utf-8?q?date-script?=
Date: Wed, 03 Jun 2026 15:47:24 +0000
Message-ID: <527622.c4614214718@nixpkgs.nixlore.dev>
In-Reply-To: <527622@nixpkgs.nixlore.dev>
References: <527622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527622#issuecomment-4614214718
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527622`
Commit: [`ed7f8377d93c894e055de5d6b23c84e61a692bb1`](https://github.com/NixOS/nixpkgs/commit/ed7f8377d93c894e055de5d6b23c84e61a692bb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed7f8377d93c894e055de5d6b23c84e61a692bb1..pull/527622/head))
Merge: [`5a9b1143dd6d4d33df3ad0dfd7eb82b436d062db`](https://github.com/NixOS/nixpkgs/commit/5a9b1143dd6d4d33df3ad0dfd7eb82b436d062db)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26894582561

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rustical

---

rustical
<pre>
---- test_initial_setup stdout ----

thread &#x27;test_initial_setup&#x27; (133764) panicked at tests/common/mod.rs:38:33:
called `Option::unwrap()` on a `None` value

---- test_principal_impersonation stdout ----

thread &#x27;test_principal_impersonation&#x27; (133766) panicked at tests/common/mod.rs:38:33:
called `Option::unwrap()` on a `None` value

failures:
    test_initial_setup
    test_ping
    test_principal_impersonation

test result: FAILED. 0 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `--test http_integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rustical

---

rustical
<pre>
---- test_initial_setup stdout ----

thread &#x27;test_initial_setup&#x27; (72859) panicked at tests/common/mod.rs:38:33:
called `Option::unwrap()` on a `None` value

---- test_principal_impersonation stdout ----

thread &#x27;test_principal_impersonation&#x27; (72861) panicked at tests/common/mod.rs:38:33:
called `Option::unwrap()` on a `None` value

failures:
    test_initial_setup
    test_ping
    test_principal_impersonation

test result: FAILED. 0 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test http_integration`</pre>
