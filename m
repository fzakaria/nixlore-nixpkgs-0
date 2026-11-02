From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chalice: 1.33.0 -> 1.34.0
Date: Mon, 02 Nov 2026 21:26:36 +0000
Message-ID: <580471.c6588866869@nixpkgs.nixlore.dev>
In-Reply-To: <580471@nixpkgs.nixlore.dev>
References: <580471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580471#issuecomment-6588866869
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580471 --checkout commit`
Commit: `ab011839a51d568974a7f0fad625166c8f085c97`

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- python313Packages.dbt-snowflake
- pacu
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy
- snowflake-cli

  ✅ 32 packages built:

- instawow
- python313Packages.chalice
- python313Packages.aioboto3
- python313Packages.karton-asciimagic
- python313Packages.aiohttp-client-cache
- python313Packages.karton-autoit-ripper
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-classifier
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-dashboard
- python313Packages.snowflake-core
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-sqlalchemy
- python313Packages.karton-yaramatcher
- python314Packages.aioboto3
- python314Packages.aiohttp-client-cache
- python314Packages.chalice
- python314Packages.cross-web
- python314Packages.karton-asciimagic
- python313Packages.cross-web
- python313Packages.strawberry-graphql
- python314Packages.karton-autoit-ripper
- python314Packages.karton-core
- python314Packages.karton-dashboard
- python314Packages.karton-mwdb-reporter
- python314Packages.karton-yaramatcher
- python314Packages.karton-classifier
- python314Packages.karton-config-extractor
- python313Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---

python314Packages.snowflake-connector-python
<pre>SKIPPED [1] test/unit/test_linux_local_file_cache.py:230: Testing on linux only
SKIPPED [1] test/unit/test_linux_local_file_cache.py:242: Testing on linux only
SKIPPED [1] test/unit/test_linux_local_file_cache.py:254: Testing on linux only
SKIPPED [1] test/unit/test_linux_local_file_cache.py:266: Testing on linux only
SKIPPED [1] test/unit/test_mfa_no_cache.py:25: Required test env is Mac/Win with no pre-installed keyring packageand available delete_temporary_credential.
SKIPPED [1] test/unit/test_gcs_client.py:153: This behavior has changed in the move from SDKs
SKIPPED [6] test/conftest.py:157: Skipping WIF test in current environment
SKIPPED [1] test/unit/aio/test_gcs_client_async.py:124: This behavior has changed in the move from SDKs
XFAIL test/unit/aio/test_auth_async.py::test_auth_password_change - SNOW-1707210: password_callback callback not implemented
XFAIL test/unit/test_dependencies.py::test_cryptography_deprecated - Deprecation warning is expected to fail the test
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR test/unit/aio/test_connection_async_unit.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED test/unit/test_configmanager.py::test_log_debug_config_file_parent_dir_permissions - AssertionError: assert &#x27;due to no permission on its parent directory&#x27; in &#x27;&#x27;
= 1 failed, 1398 passed, 63 skipped, 2 xfailed, 198 warnings, 8 errors in 35.86s =</pre>
