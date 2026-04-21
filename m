From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Tue, 21 Apr 2026 11:55:28 +0000
Message-ID: <511999.c4288315696@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#issuecomment-4288315696
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511999`
Commit: [`28ed8ad999b35d9bc3db991e8bd746d1c278ade7`](https://github.com/NixOS/nixpkgs/commit/28ed8ad999b35d9bc3db991e8bd746d1c278ade7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28ed8ad999b35d9bc3db991e8bd746d1c278ade7..pull/511999/head))
Merge: [`8aa5c9072fd2be1dbcaa6b94861a07c82a3469db`](https://github.com/NixOS/nixpkgs/commit/8aa5c9072fd2be1dbcaa6b94861a07c82a3469db)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24719375746

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- aube

---

Error logs: `x86_64-darwin`

aube
<pre>
---- client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request stdout ----

thread &#x27;client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request&#x27; (163581) panicked at /nix/build/nix-6511-300535283/aube-1.0.0-beta.10-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    client::retry_tests::fetch_timeout_triggers_transport_error
    client::retry_tests::non_retriable_4xx_does_not_retry
    client::retry_tests::retries_on_429_rate_limit
    client::retry_tests::retries_on_503_then_succeeds
    client::retry_tests::retry_after_header_on_429_overrides_computed_backoff
    client::retry_tests::retry_exhaustion_surfaces_final_5xx
    client::retry_tests::scoped_packument_request_is_url_encoded
    client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request

test result: FAILED. 94 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p aube-registry --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- aube

---

Error logs: `aarch64-darwin`

aube
<pre>
---- client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request stdout ----

thread &#x27;client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request&#x27; (118481) panicked at /nix/build/nix-7474-3829069511/aube-1.0.0-beta.10-vendor/source-registry-0/wiremock-0.6.5/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    client::retry_tests::fetch_timeout_triggers_transport_error
    client::retry_tests::non_retriable_4xx_does_not_retry
    client::retry_tests::retries_on_429_rate_limit
    client::retry_tests::retries_on_503_then_succeeds
    client::retry_tests::retry_after_header_on_429_overrides_computed_backoff
    client::retry_tests::retry_exhaustion_surfaces_final_5xx
    client::retry_tests::scoped_packument_request_is_url_encoded
    client::retry_tests::warn_timeout_is_pure_observability_and_does_not_fail_request

test result: FAILED. 94 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p aube-registry --lib`</pre>
