From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aioairq: 0.4.6 -> 0.4.7
Date: Thu, 16 Oct 2025 00:45:41 +0000
Message-ID: <452378.c3408748664@nixpkgs.nixlore.dev>
In-Reply-To: <452378@nixpkgs.nixlore.dev>
References: <452378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452378#issuecomment-3408748664
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452378`
Commit: [`c41da0ca60847bad0dc71dcc53f04fde7a679cef`](https://github.com/NixOS/nixpkgs/commit/c41da0ca60847bad0dc71dcc53f04fde7a679cef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c41da0ca60847bad0dc71dcc53f04fde7a679cef..pull/452378/head))
Merge: [`b51b373f869423267b789af46fdbd498d6964081`](https://github.com/NixOS/nixpkgs/commit/b51b373f869423267b789af46fdbd498d6964081)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18546243952

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.airq
- python312Packages.aioairq
- python312Packages.aioairq.dist
- python313Packages.aioairq
- python313Packages.aioairq.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.airq
- python312Packages.aioairq
- python312Packages.aioairq.dist
- python313Packages.aioairq
- python313Packages.aioairq.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.aioairq
- python312Packages.aioairq.dist
- python313Packages.aioairq
- python313Packages.aioairq.dist

---

Error logs: `x86_64-darwin`

python312Packages.aioairq
<pre>                    try:
                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted

/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/lib/python3.12/asyncio/base_events.py:1584: PermissionError
=========================== short test summary info ============================
ERROR tests/test_core.py::test_hanging_response_triggers_total_timeout - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
========================= 43 passed, 1 error in 1.01s ==========================</pre>

python313Packages.aioairq
<pre>                    try:
                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted

/nix/store/sq1pdvjw1sfn54dzh7495cfc7p37qa2h-python3-3.13.7/lib/python3.13/asyncio/base_events.py:1630: PermissionError
=========================== short test summary info ============================
ERROR tests/test_core.py::test_hanging_response_triggers_total_timeout - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
========================= 43 passed, 1 error in 0.97s ==========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.aioairq
- python312Packages.aioairq.dist
- python313Packages.aioairq
- python313Packages.aioairq.dist

---

Error logs: `aarch64-darwin`

python312Packages.aioairq
<pre>                    try:
                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted

/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/asyncio/base_events.py:1584: PermissionError
=========================== short test summary info ============================
ERROR tests/test_core.py::test_hanging_response_triggers_total_timeout - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
========================= 43 passed, 1 error in 0.46s ==========================</pre>

python313Packages.aioairq
<pre>                    try:
                        sock.bind(sa)
                    except OSError as err:
                        msg = (&#x27;error while attempting &#x27;
                               &#x27;to bind on address %r: %s&#x27;
                               % (sa, str(err).lower()))
                        if err.errno == errno.EADDRNOTAVAIL:
                            # Assume the family is not enabled (bpo-30945)
                            sockets.pop()
                            sock.close()
                            if self._debug:
                                logger.warning(msg)
                            continue
&gt;                       raise OSError(err.errno, msg) from None
E                       PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted

/nix/store/xjpv7j44jn7mifw8r69p7shrsh1aqmnf-python3-3.13.7/lib/python3.13/asyncio/base_events.py:1630: PermissionError
=========================== short test summary info ============================
ERROR tests/test_core.py::test_hanging_response_triggers_total_timeout - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
========================= 43 passed, 1 error in 0.42s ==========================</pre>
