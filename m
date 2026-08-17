From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 19:27:06 +0000
Message-ID: <546306.c5319251533@nixpkgs.nixlore.dev>
In-Reply-To: <546306@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#issuecomment-5319251533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546306`
Commit: `17e57dcc14c7648fff00d2389d23f5f93fd423df`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.protobuf-py
- python313Packages.protobuf-py-ext
- python313Packages.pyqwest
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python314Packages.protobuf-py-ext
- python314Packages.pyqwest

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.protobuf-py
- python313Packages.protobuf-py-ext
- python313Packages.pyqwest
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.protobuf-py
- python314Packages.protobuf-py-ext
- python314Packages.pyqwest

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 8 packages built:

- python313Packages.connectrpc
- python313Packages.protobuf-py
- python313Packages.protobuf-py-ext
- python313Packages.pyqwest
- python314Packages.connectrpc
- python314Packages.protobuf-py
- python314Packages.protobuf-py-ext
- python314Packages.pyqwest

---

python313Packages.e2b
<pre>FAILED tests/test_volume_client.py::test_async_explicit_stream_idle_timeout_above_transport_bound - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_async_stream_idle_timeout_zero_disables_idle_bound - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_sync_non_stream_read_survives_response_slower_than_idle_timeout - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_sync_stream_response_head_is_bounded_by_idle_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_transport_sends_proxy_credentials_and_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_transport_emits_pyqwest_access_log - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_round_trips_through_pyqwest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_serves_concurrent_threads - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_serves_concurrent_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_round_trips_through_pyqwest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_leaves_redirects_to_httpx - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_leaves_redirects_to_httpx - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_body_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_body_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_http1_transport_round_trips - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_http1_transport_round_trips - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_transport_sends_multipart_bodies - PermissionError: [Errno 1] Operation not permitted
================== 34 failed, 207 passed, 15 errors in 1.47s ===================</pre>

python314Packages.e2b
<pre>FAILED tests/test_volume_client.py::test_async_explicit_stream_idle_timeout_above_transport_bound - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_async_stream_idle_timeout_zero_disables_idle_bound - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_sync_non_stream_read_survives_response_slower_than_idle_timeout - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_volume_client.py::test_sync_stream_response_head_is_bounded_by_idle_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_transport_sends_proxy_credentials_and_headers - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_transport_emits_pyqwest_access_log - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_round_trips_through_pyqwest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_serves_concurrent_threads - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_serves_concurrent_requests - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_round_trips_through_pyqwest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_leaves_redirects_to_httpx - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_leaves_redirects_to_httpx - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_api_client_body_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_api_client_body_timeout_raises_httpx_read_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_http1_transport_round_trips - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_async_http1_transport_round_trips - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api_client_transport.py::test_sync_transport_sends_multipart_bodies - PermissionError: [Errno 1] Operation not permitted
================== 34 failed, 207 passed, 15 errors in 1.52s ===================</pre>
