From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyauth: 0.8.0 -> 1.0.3
Date: Fri, 28 Aug 2026 12:01:49 +0000
Message-ID: <555674.c5452259256@nixpkgs.nixlore.dev>
In-Reply-To: <555674@nixpkgs.nixlore.dev>
References: <555674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555674#issuecomment-5452259256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555674`
Commit: `fd2edaf4168ebce66dd946c5dab24dc8f8952282`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- proxyauth

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proxyauth

---

proxyauth
<pre>test tests_token::auth::tests::either_auth_form_end_to_end_with_csrf_ok_redirects_and_sets_cookie ... ok
test tests_token::auth::tests::auth_totp_success_sets_cookie_and_redirects ... ok
test tests_token::auth::tests::auth_success_json_with_csrf_sets_cookie_and_redirects ... ok
test tests_token::auth::tests::verify_password_ok_bad ... ok

failures:

---- tests_token::csrf::tests::inject_handles_gzip_encoded_html stdout ----

thread &#x27;tests_token::csrf::tests::inject_handles_gzip_encoded_html&#x27; (13955) panicked at tests/tests_token/csrf.rs:181:9:
assertion failed: verify_csrf_token(secret, tok)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    tests_token::csrf::tests::inject_handles_gzip_encoded_html

test result: FAILED. 119 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.29s

error: test failed, to rerun pass `--test mod`</pre>
