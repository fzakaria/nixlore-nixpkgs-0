From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adbutils: init at 2.12.0
Date: Fri, 29 May 2026 23:18:06 +0000
Message-ID: <525635.c4580600929@nixpkgs.nixlore.dev>
In-Reply-To: <525635@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635#issuecomment-4580600929
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525635`
Commit: [`2d1a981e4aed2bd9c2ce5de8f3e6e301f760a09c`](https://github.com/NixOS/nixpkgs/commit/2d1a981e4aed2bd9c2ce5de8f3e6e301f760a09c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d1a981e4aed2bd9c2ce5de8f3e6e301f760a09c..pull/525635/head))
Merge: [`87df02722aa492a600273b2754abe87b8b0652ec`](https://github.com/NixOS/nixpkgs/commit/87df02722aa492a600273b2754abe87b8b0652ec)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/26666915251

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.adbutils
- python314Packages.adbutils

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.adbutils
- python314Packages.adbutils

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.adbutils
- python314Packages.adbutils

---

python313Packages.adbutils
<pre>  File &quot;/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/asyncio/base_events.py&quot;, line 1641, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 7305): [errno 1] operation not permitted
=========================== short test summary info ============================
ERROR tests/test_adb_server.py::test_server_version - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_server_kill - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_host_tport_serial - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell2_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stdout - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stderr - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_screenshot - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_window_size - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_battery - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_forward.py::test_forward_list - TimeoutError: Port 7305 is not being listened to within 3 seconds
======================== 3 passed, 15 errors in 47.47s =========================</pre>

python314Packages.adbutils
<pre>  File &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/asyncio/base_events.py&quot;, line 1638, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 7305): [errno 1] operation not permitted
=========================== short test summary info ============================
ERROR tests/test_adb_server.py::test_server_version - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_server_kill - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_host_tport_serial - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell2_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stdout - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stderr - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_screenshot - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_window_size - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_battery - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_forward.py::test_forward_list - TimeoutError: Port 7305 is not being listened to within 3 seconds
======================== 3 passed, 15 errors in 47.58s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.adbutils
- python314Packages.adbutils

---

python313Packages.adbutils
<pre>  File &quot;/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/asyncio/base_events.py&quot;, line 1641, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 7305): [errno 1] operation not permitted
=========================== short test summary info ============================
ERROR tests/test_adb_server.py::test_server_version - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_server_kill - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_host_tport_serial - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell2_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stdout - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stderr - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_screenshot - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_window_size - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_battery - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_forward.py::test_forward_list - TimeoutError: Port 7305 is not being listened to within 3 seconds
======================== 3 passed, 15 errors in 46.47s =========================</pre>

python314Packages.adbutils
<pre>  File &quot;/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/asyncio/base_events.py&quot;, line 1638, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 7305): [errno 1] operation not permitted
=========================== short test summary info ============================
ERROR tests/test_adb_server.py::test_server_version - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_server_kill - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_server.py::test_host_tport_serial - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell2_pwd - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stdout - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shellv2_stderr - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_screenshot - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_window_size - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_adb_shell.py::test_shell_battery - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_devices.py::test_host_devices_extended_invalid - TimeoutError: Port 7305 is not being listened to within 3 seconds
ERROR tests/test_forward.py::test_forward_list - TimeoutError: Port 7305 is not being listened to within 3 seconds
======================== 3 passed, 15 errors in 46.67s =========================</pre>
