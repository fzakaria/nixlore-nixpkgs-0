From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] criu: 4.3 -> 4.3.1
Date: Tue, 01 Dec 2026 01:54:39 +0000
Message-ID: <595876.c7298029906@nixpkgs.nixlore.dev>
In-Reply-To: <595876@nixpkgs.nixlore.dev>
References: <595876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595876#issuecomment-7298029906
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595876`
Commit: `758ae0e5e47adcd39d25ad79e31c480645ed423f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- glances

  ✅ 19 packages built:

- criu
- crun
- ansible-builder
- cri-o
- buildah
- apx
- krunvm
- podman
- snouty
- sh4d0wup
- ansible-navigator
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- apx-gui
- out-of-tree
- hci
- hercules-ci-agent
- ramalama
- podman-desktop

---

glances
<pre>==============================================================================
INFO: [TEST_001] Default = permissive (no allowlist)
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
FAILED tests/test_restful.py::TestGlances::test_051_cors_credentials_disabled_for_wildcard_in_list - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_xmlrpc.py::TestGlancesXmlrpc::test_001_default_accepts_any_host - requests.exceptions.ReadTimeout: HTTPConnectionPool(host=&#x27;127.0.0.1&#x27;, port=...
==== 16 failed, 1017 passed, 20 skipped, 16 deselected in 220.97s (0:03:40) ====</pre>
