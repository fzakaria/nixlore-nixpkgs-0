From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ownserver: fix build
Date: Wed, 06 May 2026 08:27:35 +0000
Message-ID: <517215.c4386292221@nixpkgs.nixlore.dev>
In-Reply-To: <517215@nixpkgs.nixlore.dev>
References: <517215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517215#issuecomment-4386292221
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517215`
Commit: [`4b19a3a7c5b17fcd3b952f5a758d9f26ed710f16`](https://github.com/NixOS/nixpkgs/commit/4b19a3a7c5b17fcd3b952f5a758d9f26ed710f16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b19a3a7c5b17fcd3b952f5a758d9f26ed710f16..pull/517215/head))
Merge: [`eebf40db72d9c36a71dfa352ac97975e635e630a`](https://github.com/NixOS/nixpkgs/commit/eebf40db72d9c36a71dfa352ac97975e635e630a)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25423630890

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ownserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ownserver

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ownserver

---

Error logs: `x86_64-darwin`

ownserver
<pre>
---- proxy_client::fetch_token_test::returns_error_when_token_server_internal_error stdout ----

thread &#x27;proxy_client::fetch_token_test::returns_error_when_token_server_internal_error&#x27; (115815) panicked at /nix/build/nix-7601-3726938872/ownserver-0.7.1-vendor/source-registry-0/warp-0.3.7/src/server.rs:217:27:
error binding to 127.0.0.1:11112: error creating server listener: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;proxy_client::fetch_token_test::returns_error_when_token_server_internal_error&#x27; (115815) panicked at ownserver/src/proxy_client.rs:316:9:
assertion `left == right` failed
  left: &quot;error sending request for url (http://localhost:11112/v0/request_token)&quot;
 right: &quot;failed to generate token&quot;

failures:
    proxy_client::fetch_token_test::parse_ok_response
    proxy_client::fetch_token_test::returns_error_when_token_server_internal_error

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p ownserver --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ownserver

---

Error logs: `aarch64-darwin`

ownserver
<pre>
---- proxy_client::fetch_token_test::returns_error_when_token_server_internal_error stdout ----

thread &#x27;proxy_client::fetch_token_test::returns_error_when_token_server_internal_error&#x27; (88795) panicked at /nix/build/nix-13104-1971943378/ownserver-0.7.1-vendor/source-registry-0/warp-0.3.7/src/server.rs:217:27:
error binding to 127.0.0.1:11112: error creating server listener: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;proxy_client::fetch_token_test::returns_error_when_token_server_internal_error&#x27; (88795) panicked at ownserver/src/proxy_client.rs:316:9:
assertion `left == right` failed
  left: &quot;error sending request for url (http://localhost:11112/v0/request_token)&quot;
 right: &quot;failed to generate token&quot;

failures:
    proxy_client::fetch_token_test::parse_ok_response
    proxy_client::fetch_token_test::returns_error_when_token_server_internal_error

test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p ownserver --lib`</pre>
