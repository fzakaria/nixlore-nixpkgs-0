From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blinkpy: 0.23.0 -> 0.24.1
Date: Mon, 20 Oct 2025 17:58:30 +0000
Message-ID: <453708.c3423166573@nixpkgs.nixlore.dev>
In-Reply-To: <453708@nixpkgs.nixlore.dev>
References: <453708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453708#issuecomment-3423166573
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453708`
Commit: [`be0eb7306da7e1fa4d097b112c2bc6a1717baeb1`](https://github.com/NixOS/nixpkgs/commit/be0eb7306da7e1fa4d097b112c2bc6a1717baeb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be0eb7306da7e1fa4d097b112c2bc6a1717baeb1..pull/453708/head))
Merge: [`271a0f87c76c27b807de8ccafdefbd2a8202481a`](https://github.com/NixOS/nixpkgs/commit/271a0f87c76c27b807de8ccafdefbd2a8202481a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18659883298

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.blink

  :white_check_mark: 4 packages built:

- python312Packages.blinkpy
- python312Packages.blinkpy.dist
- python313Packages.blinkpy
- python313Packages.blinkpy.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.blink
<pre>Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/blink/test_config_flow.py::test_form - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_connect_error - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_invalid_key - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_unknown_error - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_diagnostics.py::test_entry_diagnostics - AssertionError
ERROR tests/components/blink/test_init.py::test_setup_not_ready[ClientError-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready[TimeoutError-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready[None-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready_authkey_required - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_unload_entry - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate_V0 - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate[1] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate[2] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_pin_service_calls - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_service_pin_called_with_non_blink_device - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_service_pin_called_with_unloaded_entry - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
============== 6 failed, 3 passed, 1 warning, 11 errors in 2.37s ===============</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.blink

  :white_check_mark: 4 packages built:

- python312Packages.blinkpy
- python312Packages.blinkpy.dist
- python313Packages.blinkpy
- python313Packages.blinkpy.dist

---

Error logs: `aarch64-linux`

home-assistant-component-tests.blink
<pre>Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/blink/test_config_flow.py::test_form - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_connect_error - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_invalid_key - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_config_flow.py::test_form_2fa_unknown_error - AttributeError: &lt;class &#x27;blinkpy.auth.Auth&#x27;&gt; does not have the attribute &#x27;ch...
FAILED tests/components/blink/test_diagnostics.py::test_entry_diagnostics - AssertionError
ERROR tests/components/blink/test_init.py::test_setup_not_ready[ClientError-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready[TimeoutError-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready[None-False] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_setup_not_ready_authkey_required - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_unload_entry - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate_V0 - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate[1] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_init.py::test_migrate[2] - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_pin_service_calls - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_service_pin_called_with_non_blink_device - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
ERROR tests/components/blink/test_services.py::test_service_pin_called_with_unloaded_entry - AttributeError: Mock object has no attribute &#x27;check_key_required&#x27;
============== 6 failed, 3 passed, 1 warning, 11 errors in 1.84s ===============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.blinkpy
- python312Packages.blinkpy.dist
- python313Packages.blinkpy
- python313Packages.blinkpy.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.blinkpy
- python312Packages.blinkpy.dist
- python313Packages.blinkpy
- python313Packages.blinkpy.dist
