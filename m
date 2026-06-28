From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 5.8.3 -> 5.8.4
Date: Sun, 28 Jun 2026 02:23:58 +0000
Message-ID: <536067.c4824214362@nixpkgs.nixlore.dev>
In-Reply-To: <536067@nixpkgs.nixlore.dev>
References: <536067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536067#issuecomment-4824214362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536067 --additional-package podman.tests`
Commit: `d7a368779abec248368e8c0129854b168ed1e68d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glances
- podman.tests.podman-tls-ghostunnel

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.tests.oci-containers-podman
- podman.tests.oci-containers-podman-rootless-conmon
- podman.tests.oci-containers-podman-rootless-healthy
- podman.tests.podman
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty

---

glances
<pre>
/nix/store/lkiz1ls5ivhi5dzw0nx0k0xsjcaklm4j-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/adapters.py:678: ConnectionError
----------------------------- Captured stdout call -----------------------------

==============================================================================
INFO: [TEST_001] Get all stats
HTTP RESTful request: http://localhost:61234/api/4/all
--------------------------- Captured stderr teardown ---------------------------
INFO:     Started server process [3509]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:61234 (Press CTRL+C to quit)
=========================== short test summary info ============================
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_200 - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_has_servers - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_has_required_fields - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_types - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_restful.py::TestGlances::test_001_all - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
===== 6 failed, 611 passed, 14 skipped, 16 deselected in 102.94s (0:01:42) =====</pre>
