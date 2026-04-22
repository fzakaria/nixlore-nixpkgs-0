From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Wed, 22 Apr 2026 21:47:14 +0000
Message-ID: <512536.c4300172131@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4300172131
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512536`
Commit: [`a9653bb18a8192fa9c20ca920da8efe92651cf8f`](https://github.com/NixOS/nixpkgs/commit/a9653bb18a8192fa9c20ca920da8efe92651cf8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9653bb18a8192fa9c20ca920da8efe92651cf8f..pull/512536/head))
Merge: [`bcfc78587a45cd952c67723e9df441f7f8fd42e3`](https://github.com/NixOS/nixpkgs/commit/bcfc78587a45cd952c67723e9df441f7f8fd42e3)

Logs: https://github.com/musjj/nixpkgs-review-gha/actions/runs/24803586381

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `x86_64-darwin`

wrkflw
<pre>
thread &#x27;action_resolver::tests::fetch_tests::fetch_success_parses_action_yml&#x27; (98512) panicked at /nix/build/nix-9438-4090455320/wrkflw-0.8.0-vendor/source-registry-0/wiremock-0.5.22/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- action_resolver::tests::fetch_tests::fetch_with_sub_path stdout ----

thread &#x27;action_resolver::tests::fetch_tests::fetch_with_sub_path&#x27; (98513) panicked at /nix/build/nix-9438-4090455320/wrkflw-0.8.0-vendor/source-registry-0/wiremock-0.5.22/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    action_resolver::tests::fetch_tests::auth_redirect_does_not_leak_token
    action_resolver::tests::fetch_tests::auth_retry_on_404_with_token_succeeds
    action_resolver::tests::fetch_tests::fetch_404_without_token_returns_error
    action_resolver::tests::fetch_tests::fetch_success_parses_action_yml
    action_resolver::tests::fetch_tests::fetch_with_sub_path

test result: FAILED. 393 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.21s

error: test failed, to rerun pass `-p wrkflw-executor --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `aarch64-darwin`

wrkflw
<pre>
thread &#x27;action_resolver::tests::fetch_tests::fetch_success_parses_action_yml&#x27; (70980) panicked at /nix/build/nix-4456-4198778386/wrkflw-0.8.0-vendor/source-registry-0/wiremock-0.5.22/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- action_resolver::tests::fetch_tests::fetch_with_sub_path stdout ----

thread &#x27;action_resolver::tests::fetch_tests::fetch_with_sub_path&#x27; (70981) panicked at /nix/build/nix-4456-4198778386/wrkflw-0.8.0-vendor/source-registry-0/wiremock-0.5.22/src/mock_server/builder.rs:107:46:
Failed to bind an OS port for a mock server.: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    action_resolver::tests::fetch_tests::auth_redirect_does_not_leak_token
    action_resolver::tests::fetch_tests::auth_retry_on_404_with_token_succeeds
    action_resolver::tests::fetch_tests::fetch_404_without_token_returns_error
    action_resolver::tests::fetch_tests::fetch_success_parses_action_yml
    action_resolver::tests::fetch_tests::fetch_with_sub_path

test result: FAILED. 393 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

error: test failed, to rerun pass `-p wrkflw-executor --lib`</pre>
