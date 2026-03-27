From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nono: 0.5.0 -> 0.23.0
Date: Fri, 27 Mar 2026 16:29:17 +0000
Message-ID: <503601.c4143785416@nixpkgs.nixlore.dev>
In-Reply-To: <503601@nixpkgs.nixlore.dev>
References: <503601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503601#issuecomment-4143785416
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503601`
Commit: [`a68388c0bc33fd0fc3ae0b162cd24c10a7b84bf9`](https://github.com/NixOS/nixpkgs/commit/a68388c0bc33fd0fc3ae0b162cd24c10a7b84bf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a68388c0bc33fd0fc3ae0b162cd24c10a7b84bf9..pull/503601/head))
Merge: [`74b7afb67e9808a06094eb978a25b593fa8f8cdd`](https://github.com/NixOS/nixpkgs/commit/74b7afb67e9808a06094eb978a25b593fa8f8cdd)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23655177367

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
<pre>
---- server::tests::test_proxy_env_vars stdout ----

thread &#x27;server::tests::test_proxy_env_vars&#x27; (163150) panicked at crates/nono-proxy/src/server.rs:439:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

---- server::tests::test_proxy_starts_and_binds stdout ----

thread &#x27;server::tests::test_proxy_starts_and_binds&#x27; (163151) panicked at crates/nono-proxy/src/server.rs:425:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

failures:
    server::tests::test_proxy_credential_env_vars
    server::tests::test_proxy_env_vars
    server::tests::test_proxy_starts_and_binds

test result: FAILED. 90 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p nono-proxy --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>---- server::tests::test_proxy_starts_and_binds stdout ----

thread &#x27;server::tests::test_proxy_starts_and_binds&#x27; (73706) panicked at crates/nono-proxy/src/server.rs:425:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- server::tests::test_proxy_env_vars stdout ----

thread &#x27;server::tests::test_proxy_env_vars&#x27; (73705) panicked at crates/nono-proxy/src/server.rs:439:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

failures:
    server::tests::test_proxy_credential_env_vars
    server::tests::test_proxy_env_vars
    server::tests::test_proxy_starts_and_binds

test result: FAILED. 90 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p nono-proxy --lib`</pre>
