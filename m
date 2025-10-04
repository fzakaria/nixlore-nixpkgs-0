From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Sat, 04 Oct 2025 14:55:25 +0000
Message-ID: <448486.c3368317509@nixpkgs.nixlore.dev>
In-Reply-To: <448486@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#issuecomment-3368317509
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448486`
Commit: [`c3eb49004c1cb9738f34511ec4941071ec8fa2a8`](https://github.com/NixOS/nixpkgs/commit/c3eb49004c1cb9738f34511ec4941071ec8fa2a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3eb49004c1cb9738f34511ec4941071ec8fa2a8..pull/448486/head))
Merge: [`c5d87894ceeda79f09954c5f9d16b010fa6031ab`](https://github.com/NixOS/nixpkgs/commit/c5d87894ceeda79f09954c5f9d16b010fa6031ab)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245445823

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- globus-cli
- globus-cli.dist
- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- globus-cli
- globus-cli.dist
- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- globus-cli
- globus-cli.dist
- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---

Error logs: `x86_64-darwin`

python312Packages.globus-sdk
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

/nix/store/b6v9c1s74p34vlvhi9yafjyq728wjyqp-python3-3.12.11/lib/python3.12/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 9.44s ============</pre>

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

/nix/store/0my3611ibn2ps837miaz8iicnjcp7qyq-python3-3.13.7/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 9.78s ============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- globus-cli
- globus-cli.dist
- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---

Error logs: `aarch64-darwin`

python312Packages.globus-sdk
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

/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 6.31s ============</pre>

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

/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 6.15s ============</pre>
