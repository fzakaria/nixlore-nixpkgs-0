From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-asyncio_0_21: drop
Date: Mon, 20 Oct 2025 01:21:09 +0000
Message-ID: <453130.c3420193063@nixpkgs.nixlore.dev>
In-Reply-To: <453130@nixpkgs.nixlore.dev>
References: <453130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453130#issuecomment-3420193063
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#453130](https://github.com/NixOS/nixpkgs/pull/453130)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453130  --build-args='-L'`
Commit: [`8f6ebd036e8e3a3532df723f5121320944e6feda`](https://github.com/NixOS/nixpkgs/commit/8f6ebd036e8e3a3532df723f5121320944e6feda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f6ebd036e8e3a3532df723f5121320944e6feda..pull/453130/head))
Merge: [`6cc5ec84e7ef29d2fdfbc40522e76bf855343bc9`](https://github.com/NixOS/nixpkgs/commit/6cc5ec84e7ef29d2fdfbc40522e76bf855343bc9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18638918085

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 10 packages failed to build:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---

Error logs: `x86_64-darwin`

python312Packages.asyncua
<pre>    result = function()

tests/test_history.py: 250 warnings
tests/test_history_events.py: 101 warnings
tests/test_history_limits.py: 23 warnings
  /nix/store/d7cjxrp98h97qlp4rqnsx7yww8nm9iis-python3.12-aiosqlite-0.21.0/lib/python3.12/site-packages/aiosqlite/core.py:105: DeprecationWarning: The default timestamp converter is deprecated as of Python 3.12; see the sqlite3 documentation for suggested replacement recipes
    result = function()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_callback_service.py::test_write_callback - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic128rsa15[srv_crypto_all_cert_basic128rsa150] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt[srv_crypto_all_certs0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt_success[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_failure[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_mismatched_creds[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_sync.py::test_sync_client - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_read_attributes - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
= 1 failed, 691 passed, 5 skipped, 9 deselected, 2482 warnings, 8 errors in 565.14s (0:09:25) =</pre>

python313Packages.asyncua
<pre>
tests/test_history.py: 250 warnings
tests/test_history_events.py: 101 warnings
tests/test_history_limits.py: 23 warnings
  /nix/store/j6gs30pqgw0n1bi8vfvvpskl11bfxrfv-python3.13-aiosqlite-0.21.0/lib/python3.13/site-packages/aiosqlite/core.py:105: DeprecationWarning: The default timestamp converter is deprecated as of Python 3.12; see the sqlite3 documentation for suggested replacement recipes
    result = function()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_crypto_connect.py::test_always_catch_new_cert_on_set_security - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic128rsa15[srv_crypto_all_cert_basic128rsa150] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt[srv_crypto_all_certs0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt_success[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256_encrypt_use_certificate_bytes[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_mismatched_creds[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_secure_channel_key_expiration[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_sync.py::test_sync_client_no_tl - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_xml_export - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_create_enum_sync_client - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
= 1 failed, 689 passed, 5 skipped, 10 deselected, 2464 warnings, 9 errors in 507.13s (0:08:27) =</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 10 packages failed to build:

- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist

---

Error logs: `aarch64-darwin`

python312Packages.asyncua
<pre>tests/test_history.py: 250 warnings
tests/test_history_events.py: 101 warnings
tests/test_history_limits.py: 23 warnings
  /nix/store/5hpdc4w3bvdmfxkaw7ciycmb8gmwjp4v-python3.12-aiosqlite-0.21.0/lib/python3.12/site-packages/aiosqlite/core.py:105: DeprecationWarning: The default timestamp converter is deprecated as of Python 3.12; see the sqlite3 documentation for suggested replacement recipes
    result = function()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_callback_service.py::test_write_callback - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_Aes128Sha256RsaOaep_encrypt_success[srv_crypto_all_certs0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_failure[srv_crypto_one_cert0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_failure[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_mismatched_creds[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_secure_channel_key_expiration[srv_crypto_one_cert0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_sync.py::test_sync_delete_nodes - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_read_attributes - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_client_browse_nodes - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_server_get_node - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
= 1 failed, 689 passed, 5 skipped, 9 deselected, 2482 warnings, 10 errors in 487.90s (0:08:07) =</pre>

python313Packages.asyncua
<pre>    result = function()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_crypto_connect.py::test_always_catch_new_cert_on_set_security - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_nocrypto_fail - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic256[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_basic128rsa15[srv_crypto_all_cert_basic128rsa151] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_Aes128Sha256RsaOaep_encrypt_success[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_Aes256Sha256RsaPss_encrypt_success[srv_crypto_all_certs1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_handling_mismatched_creds[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_secure_channel_key_expiration[srv_crypto_one_cert0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_validator[srv_crypto_one_cert0] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_crypto_connect.py::test_certificate_validator[srv_crypto_one_cert1] - OSError: [Errno 48] error while attempting to bind on address (&#x27;127.0.0.1&#x27;,...
ERROR tests/test_sync.py::test_sync_client_browse_nodes - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_tloop_sub - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_meth - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_sync_call_meth - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
ERROR tests/test_sync.py::test_create_enum_sync - OSError: [Errno 48] error while attempting to bind on address (&#x27;0.0.0.0&#x27;, 8...
= 1 failed, 684 passed, 5 skipped, 10 deselected, 2482 warnings, 14 errors in 429.16s (0:07:09) =</pre>
