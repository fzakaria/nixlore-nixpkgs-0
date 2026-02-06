From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Fri, 06 Feb 2026 11:04:22 +0000
Message-ID: <448486.c3859753196@nixpkgs.nixlore.dev>
In-Reply-To: <448486@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#issuecomment-3859753196
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448486`
Commit: [`27408535d151199597b65a7a18ca219c2d5ada0b`](https://github.com/NixOS/nixpkgs/commit/27408535d151199597b65a7a18ca219c2d5ada0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27408535d151199597b65a7a18ca219c2d5ada0b..pull/448486/head))
Merge: [`a108cc43a30406fdd9e8df9ddf07a68638a86a80`](https://github.com/NixOS/nixpkgs/commit/a108cc43a30406fdd9e8df9ddf07a68638a86a80)

Logs: https://github.com/Bot-wxt1221/nixpkgs-review-gha/actions/runs/21748027861

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- globus-cli
- globus-cli.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist
- python314Packages.globus-sdk
- python314Packages.globus-sdk.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- globus-cli
- globus-cli.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist
- python314Packages.globus-sdk
- python314Packages.globus-sdk.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- globus-cli
- globus-cli.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist
- python314Packages.globus-sdk
- python314Packages.globus-sdk.dist

---

Error logs: `x86_64-darwin`

python313Packages.globus-sdk
<pre>
        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 1819 passed, 37 skipped, 65 xfailed in 13.11s ============</pre>

python314Packages.globus-sdk
<pre>
        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 1819 passed, 37 skipped, 65 xfailed in 13.02s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- globus-cli
- globus-cli.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist
- python314Packages.globus-sdk
- python314Packages.globus-sdk.dist

---

Error logs: `aarch64-darwin`

python313Packages.globus-sdk
<pre>
        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1819 passed, 37 skipped, 65 xfailed in 5.71s ============</pre>

python314Packages.globus-sdk
<pre>
        &quot;&quot;&quot;
        if self.allow_reuse_address and hasattr(socket, &quot;SO_REUSEADDR&quot;):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1819 passed, 37 skipped, 65 xfailed in 5.92s ============</pre>
