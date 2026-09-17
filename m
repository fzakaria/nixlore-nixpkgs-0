From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 17 Sep 2026 21:53:01 +0000
Message-ID: <564353.c5721735112@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#issuecomment-5721735112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564353 --package python313Packages.openai --package python314Packages.openai`
Commit: `591e60af33e7fcab7cdfd16acc3c03b91434f7c8`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.openai
- python313Packages.openai

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.openai
- python314Packages.openai

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.openai
- python314Packages.openai

---

python314Packages.openai
<pre>FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestCheckpoints::test_streaming_response_list[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestCheckpoints::test_streaming_response_list[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
================= 58 failed, 5898 passed, 22 skipped in 45.04s =================</pre>

python313Packages.openai
<pre>FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestCheckpoints::test_streaming_response_list[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestCheckpoints::test_streaming_response_list[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestJobs::test_method_list_events_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[loose] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
================= 58 failed, 5898 passed, 22 skipped in 40.65s =================</pre>

---

python313Packages.openai
<pre>DEBUG    openai._base_client:_base_client.py:1109 Encountered exception: ConnectError
DEBUG    openai._base_client:_base_client.py:1170 1 retry left
INFO     openai._base_client:_base_client.py:1175 Retrying request in 0.787095 seconds (retry 2 of 2)
DEBUG    openai._base_client:_base_client.py:522 Building HTTP request: method=GET retries_taken=2
DEBUG    openai._base_client:_base_client.py:1082 Sending HTTP Request: GET
DEBUG    openai._base_client:_base_client.py:1109 Encountered exception: ConnectError
DEBUG    openai._base_client:_base_client.py:1120 Raising connection error
________________ TestAsyncCheckpoints.test_method_list[strict] _________________
[gw4] linux -- Python 3.13.15 /nix/store/s81lcrdqrwmvnqdl8h7m711xafjdx17f-python3-3.13.15/bin/python3.13
/nix/store/ybaywyyqpj05m8vqn4z32qm42bhp8r0y-python3.13-httpx2-2.9.1/lib/python3.13/site-packages/httpx2/_transports/default.py:98: in map_httpcore_exceptions
    yield
/nix/store/ybaywyyqpj05m8vqn4z32qm42bhp8r0y-python3.13-httpx2-2.9.1/lib/python3.13/site-packages/httpx2/_transports/default.py:388: in handle_async_request
    resp = await self._pool.handle_async_request(req)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d0prpz8mgwd11q3w7xb2aar6yk177dwm-python3.13-httpcore2-2.9.1/lib/python3.13/site-packages/httpcore2/_async/connection_pool.py:242: in handle_async_request
    raise exc from None
/nix/store/d0prpz8mgwd11q3w7xb2aar6yk177dwm-python3.13-httpcore2-2.9.1/lib/python3.13/site-packages/httpcore2/_async/connection_pool.py:224: in handle_async_request
    response = await connection.handle_async_request(pool_request.request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d0prpz8mgwd11q3w7xb2aar6yk177dwm-python3.13-httpcore2-2.9.1/lib/python3.13/site-p</pre>

python314Packages.openai
<pre>FAILED tests/test_uv_workflows.py::test_reviewed_root_build_still_runs_with_source_distribution_builds_disabled - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/scri...
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestCheckpoints::test_method_list_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-False] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-True] - openai.APITimeoutError: Request timed out.
FAILED tests/test_uv_workflows.py::test_dependency_lock_source_check_accepts_the_committed_lock - AssertionError: Traceback (most recent call last):
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[strict] - openai.APIConnectionError: Connection error.
FAILED tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-False] - openai.APITimeoutError: Request timed out.
FAILED tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-True] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[strict] - openai.APIConnectionError: Connection error.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_method_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_method_list_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_raw_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
============ 58 failed, 5898 passed, 22 skipped in 65.06s (0:01:05) ============</pre>

---

python313Packages.openai
<pre>FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_method_list_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_raw_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncCheckpoints::test_streaming_response_list[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_method_list_events_with_all_params[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_raw_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx2-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx2-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx2-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx2-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-True] - PermissionError: [Errno 1] Operation not permitted
====== 71 failed, 5873 passed, 22 skipped, 12 errors in 79.81s (0:01:19) =======</pre>

python314Packages.openai
<pre>FAILED tests/lib/test_fine_tuning_positional_arguments.py::TestAsyncJobs::test_streaming_response_list_events[aiohttp] - openai.APITimeoutError: Request timed out.
FAILED tests/test_uv_workflows.py::test_pydantic_v1_uses_separate_locked_environment[False] - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/ni...
FAILED tests/test_uv_workflows.py::test_pydantic_v1_uses_separate_locked_environment[True] - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/ni...
FAILED tests/test_uv_workflows.py::test_build_uses_hashed_locked_build_group[False] - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/ni...
FAILED tests/test_uv_workflows.py::test_build_uses_hashed_locked_build_group[True] - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/ni...
FAILED tests/test_uv_workflows.py::test_reviewed_root_build_still_runs_with_source_distribution_builds_disabled - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/ni...
FAILED tests/test_uv_workflows.py::test_explicit_root_build_keeps_every_public_dependency_source_build_disabled - AssertionError: env: ‘./scripts/build’: Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx2-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx2-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_sync_tls_verifies_configured_hostname[httpx-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx2-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx2-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[aiohttp-True] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-False] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_tls_hostname.py::test_async_tls_verifies_configured_hostname[httpx_aiohttp-True] - PermissionError: [Errno 1] Operation not permitted
====== 71 failed, 5873 passed, 22 skipped, 12 errors in 77.26s (0:01:17) =======</pre>
