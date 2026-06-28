From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 5.8.3 -> 5.8.4
Date: Sun, 28 Jun 2026 15:30:33 +0000
Message-ID: <536067.c4826557046@nixpkgs.nixlore.dev>
In-Reply-To: <536067@nixpkgs.nixlore.dev>
References: <536067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536067#issuecomment-4826557046
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536067`
Commit: `c18ae9a405d176a5d0fb10a459b03d85eae6aa1c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 11 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty

---

glances
<pre>INFO: [TEST_031] First allowlisted Origin reflected
=========================== short test summary info ============================
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_200 - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_returns_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_has_servers - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_has_required_fields - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_types - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListEndpoint::test_serverslist_server_protocols - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListCredentialSanitization::test_no_password_field_in_response - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListCredentialSanitization::test_no_uri_field_in_response - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListCredentialSanitization::test_no_credential_in_any_field - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListStability::test_repeated_calls_consistent - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_browser_restful.py::TestServersListStability::test_repeated_calls_never_leak_credentials - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_restful.py::TestGlances::test_001_all - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_restful.py::TestGlances::test_002_pluginslist - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_restful.py::TestGlances::test_003_plugins - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_xmlrpc.py::TestGlancesXmlrpc::test_001_default_accepts_any_host - requests.exceptions.ReadTimeout: HTTPConnectionPool(host=&#x27;127.0.0.1&#x27;, port=...
FAILED tests/test_xmlrpc.py::TestGlancesXmlrpc::test_011_secure_rejects_spoofed_host - requests.exceptions.ReadTimeout: HTTPConnectionPool(host=&#x27;127.0.0.1&#x27;, port=...
FAILED tests/test_xmlrpc.py::TestGlancesXmlrpc::test_031_cors_reflects_first_allowed_origin - requests.exceptions.ReadTimeout: HTTPConnectionPool(host=&#x27;127.0.0.1&#x27;, port=...
==== 17 failed, 600 passed, 14 skipped, 16 deselected in 247.49s (0:04:07) =====</pre>
