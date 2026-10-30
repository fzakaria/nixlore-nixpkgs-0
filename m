From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Fri, 30 Oct 2026 10:10:55 +0000
Message-ID: <568299.c6520206625@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299#issuecomment-6520206625
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#568299](https://github.com/NixOS/nixpkgs/pull/568299)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 568299`
Commit: [`e17a158252ed0022bd7087d946005c64dcc51eea`](https://github.com/NixOS/nixpkgs/commit/e17a158252ed0022bd7087d946005c64dcc51eea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e17a158252ed0022bd7087d946005c64dcc51eea..pull/568299/head))
Merge: [`529a5bebadbe9caa92442be64442e6ec07009a3b`](https://github.com/NixOS/nixpkgs/commit/529a5bebadbe9caa92442be64442e6ec07009a3b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/41032284061

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.trailbase
- python313Packages.trailbase.dist
- python314Packages.trailbase
- python314Packages.trailbase.dist
- trailbase

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.trailbase
- python313Packages.trailbase.dist
- python314Packages.trailbase
- python314Packages.trailbase.dist
- trailbase

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.trailbase
- python313Packages.trailbase.dist
- python314Packages.trailbase
- python314Packages.trailbase.dist
- trailbase

---

Error logs: `aarch64-darwin`

trailbase
<pre>---- socket_address::tests::test_parse_bind_address stdout ----

thread &#x27;socket_address::tests::test_parse_bind_address&#x27; (227582) panicked at crates/core/src/socket_address.rs:48:41:
called `Result::unwrap()` on an `Err` value: &quot;failed to parse socket address: localhost:4000:4000&quot;

failures:
    auth::oauth::oauth_test::test_oauth_callback_rejects_invalid_state
    auth::oauth::oauth_test::test_oauth_form_post_callback_via_http_router
    auth::oauth::oauth_test::test_oauth_login_flow_with_form_post_callback
    auth::oauth::oauth_test::test_oauth_login_flow_with_pkce
    auth::oauth::oauth_test::test_oauth_login_flow_without_pkce
    server::serve::tests::into_future_outside_tokio
    server::serve::tests::test_serve_local_addr
    server::serve::tests::test_with_graceful_shutdown_local_addr
    socket_address::tests::test_parse_bind_address

test result: FAILED. 219 passed; 9 failed; 0 ignored; 0 measured; 0 filtered out; finished in 19.96s

error: test failed, to rerun pass `-p trailbase --lib`</pre>
