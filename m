From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Wed, 08 Oct 2025 16:10:43 +0000
Message-ID: <434461.c3382278529@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3382278529
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434461`
Commit: [`8fbbc56100e3679991e0b0826c02efac147fec58`](https://github.com/NixOS/nixpkgs/commit/8fbbc56100e3679991e0b0826c02efac147fec58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fbbc56100e3679991e0b0826c02efac147fec58..pull/434461/head))
Merge: [`605035f39dff1aad868ee93e0477e30131a3ccfe`](https://github.com/NixOS/nixpkgs/commit/605035f39dff1aad868ee93e0477e30131a3ccfe)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/18342859274

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- apache-airflow3
- apache-airflow3.dist
- python312Packages.cadwyn
- python312Packages.cadwyn.dist
- python312Packages.greenback
- python312Packages.greenback.dist
- python312Packages.issubclass
- python312Packages.issubclass.dist
- python312Packages.pytest-fixture-classes
- python312Packages.pytest-fixture-classes.dist
- python312Packages.retryhttp
- python312Packages.retryhttp.dist
- python312Packages.svcs
- python312Packages.svcs.dist
- python313Packages.cadwyn
- python313Packages.cadwyn.dist
- python313Packages.greenback
- python313Packages.greenback.dist
- python313Packages.issubclass
- python313Packages.issubclass.dist
- python313Packages.pytest-fixture-classes
- python313Packages.pytest-fixture-classes.dist
- python313Packages.retryhttp
- python313Packages.retryhttp.dist
- python313Packages.svcs
- python313Packages.svcs.dist

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- apache-airflow3
- apache-airflow3.dist
- python312Packages.cadwyn
- python312Packages.cadwyn.dist
- python312Packages.greenback
- python312Packages.greenback.dist
- python312Packages.issubclass
- python312Packages.issubclass.dist
- python312Packages.pytest-fixture-classes
- python312Packages.pytest-fixture-classes.dist
- python312Packages.retryhttp
- python312Packages.retryhttp.dist
- python312Packages.svcs
- python312Packages.svcs.dist
- python313Packages.cadwyn
- python313Packages.cadwyn.dist
- python313Packages.greenback
- python313Packages.greenback.dist
- python313Packages.issubclass
- python313Packages.issubclass.dist
- python313Packages.pytest-fixture-classes
- python313Packages.pytest-fixture-classes.dist
- python313Packages.retryhttp
- python313Packages.retryhttp.dist
- python313Packages.svcs
- python313Packages.svcs.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- apache-airflow3
- apache-airflow3.dist
- python312Packages.cadwyn
- python312Packages.cadwyn.dist
- python312Packages.svcs
- python312Packages.svcs.dist
- python313Packages.cadwyn
- python313Packages.cadwyn.dist
- python313Packages.svcs
- python313Packages.svcs.dist

  :white_check_mark: 16 packages built:

- python312Packages.greenback
- python312Packages.greenback.dist
- python312Packages.issubclass
- python312Packages.issubclass.dist
- python312Packages.pytest-fixture-classes
- python312Packages.pytest-fixture-classes.dist
- python312Packages.retryhttp
- python312Packages.retryhttp.dist
- python313Packages.greenback
- python313Packages.greenback.dist
- python313Packages.issubclass
- python313Packages.issubclass.dist
- python313Packages.pytest-fixture-classes
- python313Packages.pytest-fixture-classes.dist
- python313Packages.retryhttp
- python313Packages.retryhttp.dist

---

Error logs: `x86_64-darwin`

python312Packages.svcs
<pre>
/nix/store/lykhqadwwlc89lxiyvpms7hkx1nxznw6-python3-3.12.11/lib/python3.12/asyncio/base_events.py:1584: PermissionError
------------------------------ Captured log call -------------------------------
WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=============================== warnings summary ===============================
../../../store/z18wzj5lwj6axq64fd98dhmlhh3zg1ax-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5
  /nix/store/z18wzj5lwj6axq64fd98dhmlhh3zg1ax-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5: DeprecationWarning: &#x27;cgi&#x27; is deprecated and slated for removal in Python 3.13
    from cgi import parse_header

../../../store/z78vpaqcps74k7jhxrsxla2865ng9rrp-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2
  /nix/store/z78vpaqcps74k7jhxrsxla2865ng9rrp-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_aclose_registry_ok - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_registrations - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_get_pings - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_client_pool_register_value - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
================== 4 failed, 128 passed, 2 warnings in 7.27s ===================</pre>

python313Packages.svcs
<pre>  /nix/store/awnr4xybpjnwhq3h1jvrz80v9wf5i5gr-python3.13-pyramid-2.0.2/lib/python3.13/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

tests/integrations/test_fastapi.py::test_integration[True-True]
  /nix/store/59h9f7hwjrmlf16lfmfpyzc71sq2ji5w-python3.13-svcs-25.1.0/lib/python3.13/site-packages/svcs/_core.py:220: ResourceWarning: Registry was garbage-collected with pending cleanups.
    warnings.warn(

tests/integrations/test_fastapi.py::test_integration[True-True]
  /nix/store/ay15kagv927bzzmjdj6lxmn28by1ryxj-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/client.py:453: ResourceWarning: Unclosed client session &lt;aiohttp.client.ClientSession object at 0x112562900&gt;
    _warnings.warn(
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_aclose_registry_ok - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_registrations - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_get_pings - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_client_pool_register_value - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
================== 4 failed, 128 passed, 3 warnings in 4.95s ===================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- apache-airflow3
- apache-airflow3.dist
- python312Packages.cadwyn
- python312Packages.cadwyn.dist
- python312Packages.svcs
- python312Packages.svcs.dist
- python313Packages.cadwyn
- python313Packages.cadwyn.dist
- python313Packages.svcs
- python313Packages.svcs.dist

  :white_check_mark: 16 packages built:

- python312Packages.greenback
- python312Packages.greenback.dist
- python312Packages.issubclass
- python312Packages.issubclass.dist
- python312Packages.pytest-fixture-classes
- python312Packages.pytest-fixture-classes.dist
- python312Packages.retryhttp
- python312Packages.retryhttp.dist
- python313Packages.greenback
- python313Packages.greenback.dist
- python313Packages.issubclass
- python313Packages.issubclass.dist
- python313Packages.pytest-fixture-classes
- python313Packages.pytest-fixture-classes.dist
- python313Packages.retryhttp
- python313Packages.retryhttp.dist

---

Error logs: `aarch64-darwin`

python312Packages.svcs
<pre>
/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/asyncio/base_events.py:1584: PermissionError
------------------------------ Captured log call -------------------------------
WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=============================== warnings summary ===============================
../../../store/8azy4l9hhm54z2h1ac9fc1xxizhn02dx-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5
  /nix/store/8azy4l9hhm54z2h1ac9fc1xxizhn02dx-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5: DeprecationWarning: &#x27;cgi&#x27; is deprecated and slated for removal in Python 3.13
    from cgi import parse_header

../../../store/24iqblmxlib5n3iqrcvqldykcp3vwps4-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2
  /nix/store/24iqblmxlib5n3iqrcvqldykcp3vwps4-python3.12-pyramid-2.0.2/lib/python3.12/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_aclose_registry_ok - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_registrations - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_get_pings - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_client_pool_register_value - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
================== 4 failed, 128 passed, 2 warnings in 2.45s ===================</pre>

python313Packages.svcs
<pre>  /nix/store/qxvpq49jjpsarrdaa1cq8csprgdi7126-python3.13-pyramid-2.0.2/lib/python3.13/site-packages/pyramid/asset.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

tests/integrations/test_fastapi.py::test_integration[True-True]
  /nix/store/q97symyff5936m596zls500p90aq270z-python3.13-svcs-25.1.0/lib/python3.13/site-packages/svcs/_core.py:220: ResourceWarning: Registry was garbage-collected with pending cleanups.
    warnings.warn(

tests/integrations/test_fastapi.py::test_integration[True-True]
  /nix/store/h09cb0mcawwpxsja1r2z5h1bkf6g66b0-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/client.py:453: ResourceWarning: Unclosed client session &lt;aiohttp.client.ClientSession object at 0x108942a50&gt;
    _warnings.warn(
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_aclose_registry_ok - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_registrations - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_get_pings - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/integrations/test_aiohttp.py::TestAIOHTTP::test_client_pool_register_value - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
================== 4 failed, 128 passed, 3 warnings in 1.82s ===================</pre>
