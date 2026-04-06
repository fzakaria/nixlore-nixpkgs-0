From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: init at 0.0.22
Date: Mon, 06 Apr 2026 10:34:14 +0000
Message-ID: <506365.c4191721906@nixpkgs.nixlore.dev>
In-Reply-To: <506365@nixpkgs.nixlore.dev>
References: <506365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506365#issuecomment-4191721906
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506365`
Commit: [`1f6c443222719357a4265e796aab6109b20fbfea`](https://github.com/NixOS/nixpkgs/commit/1f6c443222719357a4265e796aab6109b20fbfea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f6c443222719357a4265e796aab6109b20fbfea..pull/506365/head))
Merge: [`b2ec606272ec3abbdfb642eedf65dffc668b1336`](https://github.com/NixOS/nixpkgs/commit/b2ec606272ec3abbdfb642eedf65dffc668b1336)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/24027880639

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openshell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openshell

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openshell

---

Error logs: `x86_64-darwin`

openshell
<pre>
thread &#x27;run::tests::http_health_check_supports_plain_http_endpoints&#x27; (160580) panicked at crates/openshell-cli/src/run.rs:5513:57:
bind listener: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    auth::tests::callback_server_captures_token_with_valid_code
    auth::tests::callback_server_cors_reflects_gateway_origin
    auth::tests::callback_server_handles_cors_preflight
    auth::tests::callback_server_handles_fragmented_post_body
    auth::tests::callback_server_rejects_get_method
    auth::tests::callback_server_rejects_missing_fields
    auth::tests::callback_server_rejects_missing_origin
    auth::tests::callback_server_rejects_wrong_code
    auth::tests::callback_server_rejects_wrong_origin
    run::tests::http_health_check_supports_plain_http_endpoints

test result: FAILED. 63 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.21s

error: test failed, to rerun pass `-p openshell-cli --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openshell

---

Error logs: `aarch64-darwin`

openshell
<pre>
thread &#x27;run::tests::http_health_check_supports_plain_http_endpoints&#x27; (97802) panicked at crates/openshell-cli/src/run.rs:5513:57:
bind listener: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    auth::tests::callback_server_captures_token_with_valid_code
    auth::tests::callback_server_cors_reflects_gateway_origin
    auth::tests::callback_server_handles_cors_preflight
    auth::tests::callback_server_handles_fragmented_post_body
    auth::tests::callback_server_rejects_get_method
    auth::tests::callback_server_rejects_missing_fields
    auth::tests::callback_server_rejects_missing_origin
    auth::tests::callback_server_rejects_wrong_code
    auth::tests::callback_server_rejects_wrong_origin
    run::tests::http_health_check_supports_plain_http_endpoints

test result: FAILED. 63 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `-p openshell-cli --lib`</pre>
