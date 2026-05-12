From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.5.1 -> 0.7.5
Date: Tue, 12 May 2026 21:47:58 +0000
Message-ID: <519312.c4435101009@nixpkgs.nixlore.dev>
In-Reply-To: <519312@nixpkgs.nixlore.dev>
References: <519312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519312#issuecomment-4435101009
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519312`
Commit: [`e457bd8315538975e05b37d0930d94c875101157`](https://github.com/NixOS/nixpkgs/commit/e457bd8315538975e05b37d0930d94c875101157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e457bd8315538975e05b37d0930d94c875101157..pull/519312/head))
Merge: [`ef5328a4ef30c1ff30eddb5bd45e8bfd39c99807`](https://github.com/NixOS/nixpkgs/commit/ef5328a4ef30c1ff30eddb5bd45e8bfd39c99807)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25761221049

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeroclaw

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zeroclaw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zeroclaw

---

Error logs: `x86_64-darwin`

zeroclaw
<pre>
---- tests::fetch_pairing_code_reads_gateway_pair_code_response stdout ----

thread &#x27;tests::fetch_pairing_code_reads_gateway_pair_code_response&#x27; (276292) panicked at /nix/build/nix-5646-2592549950/cargo-deps-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::exchange_pairing_code_posts_code_and_returns_token stdout ----

thread &#x27;tests::exchange_pairing_code_posts_code_and_returns_token&#x27; (276291) panicked at /nix/build/nix-5646-2592549950/cargo-deps-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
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

thread &#x27;tests::fetch_pairing_code_reads_gateway_pair_code_response&#x27; (184725) panicked at /nix/build/nix-6175-2152978181/cargo-deps-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::exchange_pairing_code_posts_code_and_returns_token stdout ----

thread &#x27;tests::exchange_pairing_code_posts_code_and_returns_token&#x27; (184724) panicked at /nix/build/nix-6175-2152978181/cargo-deps-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    tests::exchange_pairing_code_posts_code_and_returns_token
    tests::fetch_pairing_code_reads_gateway_pair_code_response

test result: FAILED. 16 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin zeroclaw-acp-bridge`</pre>
