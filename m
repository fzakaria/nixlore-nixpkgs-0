From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.35.0 -> 0.43.1
Date: Wed, 29 Apr 2026 09:01:53 +0000
Message-ID: <511814.c4342249278@nixpkgs.nixlore.dev>
In-Reply-To: <511814@nixpkgs.nixlore.dev>
References: <511814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511814#issuecomment-4342249278
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511814`
Commit: [`1902c2a850f60081410c2bc3f4eedc4abc12cde1`](https://github.com/NixOS/nixpkgs/commit/1902c2a850f60081410c2bc3f4eedc4abc12cde1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1902c2a850f60081410c2bc3f4eedc4abc12cde1..pull/511814/head))
Merge: [`2df9f359bf47ab8917b528565d90ce86bdb27ad8`](https://github.com/NixOS/nixpkgs/commit/2df9f359bf47ab8917b528565d90ce86bdb27ad8)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/25098871302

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
<pre>---- server::tests::test_proxy_env_vars stdout ----

thread &#x27;server::tests::test_proxy_env_vars&#x27; (171221) panicked at crates/nono-proxy/src/server.rs:585:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

---- server::tests::test_proxy_starts_and_binds stdout ----

thread &#x27;server::tests::test_proxy_starts_and_binds&#x27; (171222) panicked at crates/nono-proxy/src/server.rs:571:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

failures:
    server::tests::test_no_proxy_empty_without_direct_connect_ports
    server::tests::test_proxy_credential_env_vars
    server::tests::test_proxy_env_vars
    server::tests::test_proxy_starts_and_binds

test result: FAILED. 184 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `-p nono-proxy --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>---- server::tests::test_proxy_env_vars stdout ----

thread &#x27;server::tests::test_proxy_env_vars&#x27; (83408) panicked at crates/nono-proxy/src/server.rs:585:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

---- server::tests::test_proxy_starts_and_binds stdout ----

thread &#x27;server::tests::test_proxy_starts_and_binds&#x27; (83409) panicked at crates/nono-proxy/src/server.rs:571:42:
called `Result::unwrap()` on an `Err` value: Bind { addr: &quot;127.0.0.1:0&quot;, source: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; } }

failures:
    server::tests::test_no_proxy_empty_without_direct_connect_ports
    server::tests::test_proxy_credential_env_vars
    server::tests::test_proxy_env_vars
    server::tests::test_proxy_starts_and_binds

test result: FAILED. 184 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p nono-proxy --lib`</pre>
