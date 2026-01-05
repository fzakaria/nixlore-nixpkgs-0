From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: 0.1.2 -> 0.1.3
Date: Mon, 05 Jan 2026 09:08:43 +0000
Message-ID: <477069.c3709532145@nixpkgs.nixlore.dev>
In-Reply-To: <477069@nixpkgs.nixlore.dev>
References: <477069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477069#issuecomment-3709532145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477069`
Commit: [`4ac7816a935886e0ef0d5e3b981e3beb5e34e905`](https://github.com/NixOS/nixpkgs/commit/4ac7816a935886e0ef0d5e3b981e3beb5e34e905) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ac7816a935886e0ef0d5e3b981e3beb5e34e905..pull/477069/head))
Merge: [`e4680a479574a7a748306f2369d24e3dc6352aaf`](https://github.com/NixOS/nixpkgs/commit/e4680a479574a7a748306f2369d24e3dc6352aaf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20709727735

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477069-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jvds1b619yx3q6kvllajky1sqhri0nr-nxv-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477069-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi0s6x1slf1f1070qwqwirdfhijx1s6w-nxv-0.1.3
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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nxv

---

Error logs: `x86_64-darwin`

nxv
<pre>thread &#x27;test_update_with_mock_http_server&#x27; (141738) panicked at tests/integration.rs:1155:22:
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

test result: FAILED. 48 passed; 11 failed; 9 ignored; 0 measured; 0 filtered out; finished in 4.77s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nxv

---

Error logs: `aarch64-darwin`

nxv
<pre>thread &#x27;test_update_with_mock_http_server&#x27; (124668) panicked at tests/integration.rs:1155:22:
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

test result: FAILED. 48 passed; 11 failed; 9 ignored; 0 measured; 0 filtered out; finished in 0.31s

error: test failed, to rerun pass `--test integration`</pre>
