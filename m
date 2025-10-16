From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.globus-sdk 3.63.0 -> 3.65.0
Date: Thu, 16 Oct 2025 00:46:28 +0000
Message-ID: <452382.c3408749854@nixpkgs.nixlore.dev>
In-Reply-To: <452382@nixpkgs.nixlore.dev>
References: <452382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452382#issuecomment-3408749854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452382`
Commit: [`11ca64d8ffe3dc6c4f32a941128b700989d143d9`](https://github.com/NixOS/nixpkgs/commit/11ca64d8ffe3dc6c4f32a941128b700989d143d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11ca64d8ffe3dc6c4f32a941128b700989d143d9..pull/452382/head))
Merge: [`c3664606a8b1b552bde4c79a1b900195f3594565`](https://github.com/NixOS/nixpkgs/commit/c3664606a8b1b552bde4c79a1b900195f3594565)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18546243788

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- globus-cli
- globus-cli.dist

  :white_check_mark: 4 packages built:

- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---

Error logs: `x86_64-linux`

globus-cli
<pre>adding &#x27;globus_cli/termio/printers/record_printer.py&#x27;
adding &#x27;globus_cli/termio/printers/table_printer.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/__init__.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/_formatter.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/unix_printer.py&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/METADATA&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/WHEEL&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/top_level.txt&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built globus_cli-3.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for globus_cli-3.38.0-py3-none-any.whl
  - globus-sdk==3.63.0 not satisfied by version 3.65.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- globus-cli
- globus-cli.dist

  :white_check_mark: 4 packages built:

- python312Packages.globus-sdk
- python312Packages.globus-sdk.dist
- python313Packages.globus-sdk
- python313Packages.globus-sdk.dist

---

Error logs: `aarch64-linux`

globus-cli
<pre>adding &#x27;globus_cli/termio/printers/record_printer.py&#x27;
adding &#x27;globus_cli/termio/printers/table_printer.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/__init__.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/_formatter.py&#x27;
adding &#x27;globus_cli/termio/printers/unix_printer/unix_printer.py&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/METADATA&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/WHEEL&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/top_level.txt&#x27;
adding &#x27;globus_cli-3.38.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built globus_cli-3.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for globus_cli-3.38.0-py3-none-any.whl
  - globus-sdk==3.63.0 not satisfied by version 3.65.0</pre>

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

/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/lib/python3.12/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 1715 passed, 37 skipped, 74 xfailed in 15.45s ============</pre>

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

/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
=========== 3 failed, 1715 passed, 37 skipped, 74 xfailed in 14.50s ============</pre>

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

/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 5.36s ============</pre>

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

/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?code=abc123-abc123] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost?error=bad_login-expected_result1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/login_flows/test_local_server.py::test_server[localhost-expected_result2] - PermissionError: [Errno 1] Operation not permitted
============ 3 failed, 1715 passed, 37 skipped, 74 xfailed in 5.26s ============</pre>
