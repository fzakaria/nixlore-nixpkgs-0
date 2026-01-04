From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: init at 0.1.2
Date: Sun, 04 Jan 2026 10:33:06 +0000
Message-ID: <476810.c3707954568@nixpkgs.nixlore.dev>
In-Reply-To: <476810@nixpkgs.nixlore.dev>
References: <476810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476810#issuecomment-3707954568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476810`
Commit: [`a27f74848fb7718f0f03b13aa0ae9e25d4542778`](https://github.com/NixOS/nixpkgs/commit/a27f74848fb7718f0f03b13aa0ae9e25d4542778) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a27f74848fb7718f0f03b13aa0ae9e25d4542778..pull/476810/head))
Merge: [`f38a3704ddf4c6c30bee2506b5e6f58df5580192`](https://github.com/NixOS/nixpkgs/commit/f38a3704ddf4c6c30bee2506b5e6f58df5580192)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20691298522

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476810-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0iyd3xmiz4fr29m2xnychmxwizjgak5w-nxv-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476810-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n06gq5aymjk24mzrkfmnbq5wr3mp5fhb-nxv-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nxv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nxv

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nxv

---

Error logs: `x86_64-darwin`

nxv
<pre>thread &#x27;test_update_skip_verify_shows_warning&#x27; (132936) panicked at tests/integration.rs:1677:22:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;the server is not running (context: receiving on a closed channel)&quot;) }

failures:
    test_clear_error_message_invalid_manifest_version
    test_full_delta_update_workflow
    test_no_data_corruption_on_failed_download
    test_temp_files_cleaned_up_on_failure
    test_update_already_up_to_date
    test_update_checksum_mismatch
    test_update_delta_available
    test_update_fails_without_signature_when_verify_enabled
    test_update_network_error_handling
    test_update_skip_verify_shows_warning
    test_update_with_mock_http_server

test result: FAILED. 47 passed; 11 failed; 9 ignored; 0 measured; 0 filtered out; finished in 3.05s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nxv

---

Error logs: `aarch64-darwin`

nxv
<pre>thread &#x27;test_update_with_mock_http_server&#x27; (86706) panicked at tests/integration.rs:1131:22:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;the server is not running (context: receiving on a closed channel)&quot;) }

failures:
    test_clear_error_message_invalid_manifest_version
    test_full_delta_update_workflow
    test_no_data_corruption_on_failed_download
    test_temp_files_cleaned_up_on_failure
    test_update_already_up_to_date
    test_update_checksum_mismatch
    test_update_delta_available
    test_update_fails_without_signature_when_verify_enabled
    test_update_network_error_handling
    test_update_skip_verify_shows_warning
    test_update_with_mock_http_server

test result: FAILED. 47 passed; 11 failed; 9 ignored; 0 measured; 0 filtered out; finished in 0.25s

error: test failed, to rerun pass `--test integration`</pre>
