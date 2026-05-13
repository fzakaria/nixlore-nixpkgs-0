From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 07:41:59 +0000
Message-ID: <519665.c4438561574@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#issuecomment-4438561574
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519665`
Commit: [`76091453d2700f122f2d54d211acebe04932ac08`](https://github.com/NixOS/nixpkgs/commit/76091453d2700f122f2d54d211acebe04932ac08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76091453d2700f122f2d54d211acebe04932ac08..pull/519665/head))
Merge: [`89b0e92123bed47393076e9f168340ba1ff6bc3e`](https://github.com/NixOS/nixpkgs/commit/89b0e92123bed47393076e9f168340ba1ff6bc3e)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25783708245

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeroclaw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zeroclaw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zeroclaw

---

Error logs: `x86_64-darwin`

zeroclaw
<pre>
---- tests::exchange_pairing_code_posts_code_and_returns_token stdout ----

thread &#x27;tests::exchange_pairing_code_posts_code_and_returns_token&#x27; (197886) panicked at /nix/build/nix-4710-3666003902/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::fetch_pairing_code_reads_gateway_pair_code_response stdout ----

thread &#x27;tests::fetch_pairing_code_reads_gateway_pair_code_response&#x27; (197887) panicked at /nix/build/nix-4710-3666003902/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    tests::exchange_pairing_code_posts_code_and_returns_token
    tests::fetch_pairing_code_reads_gateway_pair_code_response

test result: FAILED. 16 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin zeroclaw-acp-bridge`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zeroclaw

---

Error logs: `aarch64-darwin`

zeroclaw
<pre>
---- tests::fetch_pairing_code_reads_gateway_pair_code_response stdout ----

thread &#x27;tests::fetch_pairing_code_reads_gateway_pair_code_response&#x27; (132870) panicked at /nix/build/nix-4133-2842160021/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- tests::exchange_pairing_code_posts_code_and_returns_token stdout ----

thread &#x27;tests::exchange_pairing_code_posts_code_and_returns_token&#x27; (132869) panicked at /nix/build/nix-4133-2842160021/zeroclaw-0.7.5-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    tests::exchange_pairing_code_posts_code_and_returns_token
    tests::fetch_pairing_code_reads_gateway_pair_code_response

test result: FAILED. 16 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin zeroclaw-acp-bridge`</pre>
