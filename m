From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krunvm: 0.2.6 -> 0.2.7, libkrun: 1.19.7 -> 1.19.8
Date: Tue, 24 Nov 2026 16:26:16 +0000
Message-ID: <585219.c7137664599@nixpkgs.nixlore.dev>
In-Reply-To: <585219@nixpkgs.nixlore.dev>
References: <585219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585219#issuecomment-7137664599
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585219`
Commit: `0fc6edb119df59540cdce04f9b8430fe22ba22e0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- glances

  ✅ 22 packages built:

- libkrun
- libkrun-tdx
- ansible-builder
- crun
- podman
- buildah
- krunvm
- libkrun-sev
- apx
- python314Packages.ansible-builder
- cri-o
- sh4d0wup
- snouty
- python313Packages.ansible-builder
- ansible-navigator
- ramalama
- out-of-tree
- apx-gui
- muvm
- podman-desktop
- hercules-ci-agent
- hci

---

glances
<pre>            if isinstance(e.reason, _ProxyError):
                raise ProxyError(e, request=request)

            if isinstance(e.reason, _SSLError):
                # This branch is for urllib3 v1.22 and later.
                raise SSLError(e, request=request)

&gt;           raise ConnectionError(e, request=request)
E           requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, port=61237): Max retries exceeded with url: /api/4/serverslist (Caused by NewConnectionError(&quot;HTTPConnection(host=&#x27;localhost&#x27;, port=61237): Failed to establish a new connection: [Errno 111] Connection refused&quot;))

/nix/store/9dm87jj4ygvqxapgc8lvrifmpi6i6l0d-python3.14-requests-2.34.2/lib/python3.14/site-packages/requests/adapters.py:729: ConnectionError
--------------------------- Captured stderr teardown ---------------------------
INFO:     Started server process [1325]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:61237 (Press CTRL+C to quit)
=========================== short test summary info ============================
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_200 - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
===== 2 failed, 1031 passed, 20 skipped, 16 deselected in 89.58s (0:01:29) =====</pre>
