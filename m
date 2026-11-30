From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 4.3 -> 4.3.1
Date: Mon, 30 Nov 2026 06:08:44 +0000
Message-ID: <595397.c7270348778@nixpkgs.nixlore.dev>
In-Reply-To: <595397@nixpkgs.nixlore.dev>
References: <595397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595397#issuecomment-7270348778
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595397`
Commit: `f80c6ebb48bcc6a7a1df41b2e0f7d7ef796420c3`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- glances

  ✅ 19 packages built:

- criu
- crun
- ansible-builder
- apx
- podman
- python314Packages.ansible-builder
- snouty
- sh4d0wup
- python313Packages.ansible-builder
- buildah
- krunvm
- ramalama
- apx-gui
- cri-o
- out-of-tree
- ansible-navigator
- podman-desktop
- hercules-ci-agent
- hci

---

glances
<pre>
&gt;           raise ConnectionError(e, request=request)
E           requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, port=61237): Max retries exceeded with url: /api/4/serverslist (Caused by NewConnectionError(&quot;HTTPConnection(host=&#x27;localhost&#x27;, port=61237): Failed to establish a new connection: [Errno 111] Connection refused&quot;))

/nix/store/9dm87jj4ygvqxapgc8lvrifmpi6i6l0d-python3.14-requests-2.34.2/lib/python3.14/site-packages/requests/adapters.py:729: ConnectionError
--------------------------- Captured stderr teardown ---------------------------
INFO:     Started server process [1322]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:61237 (Press CTRL+C to quit)
=========================== short test summary info ============================
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_200 - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_has_servers - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_has_required_fields - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_types - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_protocols - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListCredentialSanitization::test_no_password_field_in_response - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListCredentialSanitization::test_no_uri_field_in_response - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
==== 8 failed, 1025 passed, 20 skipped, 16 deselected in 141.35s (0:02:21) =====</pre>
