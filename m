From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-roborock: 3.8.1 -> 3.8.5
Date: Sun, 30 Nov 2025 00:15:38 +0000
Message-ID: <466412.c3592047956@nixpkgs.nixlore.dev>
In-Reply-To: <466412@nixpkgs.nixlore.dev>
References: <466412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466412#issuecomment-3592047956
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__darwinAllowLocalNetworking` maybe?

## `nixpkgs-review` result for [#466412](https://github.com/NixOS/nixpkgs/pull/466412)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466412`
Commit: [`350790cd326a8de7639c957a53d307433643e26e`](https://github.com/NixOS/nixpkgs/commit/350790cd326a8de7639c957a53d307433643e26e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/350790cd326a8de7639c957a53d307433643e26e..pull/466412/head))
Merge: [`b9750b8d6517bf43276be6ca19010b1e94ddca7b`](https://github.com/NixOS/nixpkgs/commit/b9750b8d6517bf43276be6ca19010b1e94ddca7b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19791053757

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.roborock
- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-roborock
<pre>ERROR tests/test_a01_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_connect - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_already_disconnected - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_already_disconnected - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure_response - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_release - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_release - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_get_room_mapping - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_get_room_mapping - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_publish_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_publish_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_future_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
============ 4 failed, 225 passed, 26 warnings, 32 errors in 39.20s ============
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x1133cab70&gt;</pre>

python313Packages.python-roborock
<pre>ERROR tests/test_a01_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_connect - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_already_disconnected - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_already_disconnected - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure_response - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_release - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_release - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_get_room_mapping - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_get_room_mapping - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_publish_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_publish_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_future_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
============ 4 failed, 225 passed, 26 warnings, 32 errors in 38.64s ============
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x11300ef90&gt;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-roborock
<pre>ERROR tests/test_a01_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_connect - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_already_disconnected - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_already_disconnected - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure_response - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_release - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_release - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_get_room_mapping - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_get_room_mapping - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_publish_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_publish_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_future_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
============ 4 failed, 225 passed, 26 warnings, 32 errors in 36.04s ============
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x1071274d0&gt;</pre>

python313Packages.python-roborock
<pre>ERROR tests/test_a01_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_connect - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_connect - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_already_disconnected - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_already_disconnected - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_disconnect_failure_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_disconnect_failure_response - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_async_release - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_async_release - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_get_room_mapping - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_get_room_mapping - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_publish_failure - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_publish_failure - AssertionError: Not all fake responses were consumed
ERROR tests/test_api.py::test_future_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_api.py::test_future_timeout - AssertionError: Not all fake responses were consumed
============ 4 failed, 225 passed, 26 warnings, 32 errors in 35.82s ============
Unclosed client session
client_session: &lt;aiohttp.client.ClientSession object at 0x106aca270&gt;</pre>
