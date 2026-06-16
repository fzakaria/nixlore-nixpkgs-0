From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.websockify: migrate to pyproject
Date: Tue, 16 Jun 2026 12:28:22 +0000
Message-ID: <532305.c4718728279@nixpkgs.nixlore.dev>
In-Reply-To: <532305@nixpkgs.nixlore.dev>
References: <532305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532305#issuecomment-4718728279
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532305`
Commit: [`ce08c9da2f6094594ce098c339cf84b678c5e230`](https://github.com/NixOS/nixpkgs/commit/ce08c9da2f6094594ce098c339cf84b678c5e230) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce08c9da2f6094594ce098c339cf84b678c5e230..pull/532305/head))
Merge: [`49e39485e2e3fdcc495fcf3e03c95af7e526bf27`](https://github.com/NixOS/nixpkgs/commit/49e39485e2e3fdcc495fcf3e03c95af7e526bf27)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27616649933

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- novnc
- python313Packages.websockify
- python313Packages.websockify.dist
- python314Packages.websockify
- python314Packages.websockify.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- novnc
- python313Packages.websockify
- python313Packages.websockify.dist
- python314Packages.websockify
- python314Packages.websockify.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- novnc
- python313Packages.websockify
- python313Packages.websockify.dist
- python314Packages.websockify
- python314Packages.websockify.dist

---

Error logs: `x86_64-darwin`

python313Packages.websockify
<pre>        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        &quot;&quot;&quot;
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
&gt;       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/socket.py:977: gaierror
=========================== short test summary info ============================
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_keyboardinterrupt - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_systemexit - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 3 failed, 83 passed, 1 deselected in 3.55s ==================</pre>

python314Packages.websockify
<pre>        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        &quot;&quot;&quot;
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
&gt;       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socket.py:983: gaierror
=========================== short test summary info ============================
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_keyboardinterrupt - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_systemexit - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 3 failed, 83 passed, 1 deselected in 3.42s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- novnc
- python313Packages.websockify
- python313Packages.websockify.dist
- python314Packages.websockify
- python314Packages.websockify.dist

---

Error logs: `aarch64-darwin`

python313Packages.websockify
<pre>        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        &quot;&quot;&quot;
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
&gt;       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socket.py:977: gaierror
=========================== short test summary info ============================
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_keyboardinterrupt - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_systemexit - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 3 failed, 83 passed, 1 deselected in 1.90s ==================</pre>

python314Packages.websockify
<pre>        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        &quot;&quot;&quot;
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
&gt;       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/socket.py:983: gaierror
=========================== short test summary info ============================
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_keyboardinterrupt - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
FAILED tests/test_websockifyserver.py::WebSockifyServerTestCase::test_start_server_systemexit - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 3 failed, 83 passed, 1 deselected in 1.79s ==================</pre>
