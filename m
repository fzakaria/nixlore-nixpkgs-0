From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webtest-aiohttp: add aiohttp to dependencies
Date: Sun, 27 Jul 2025 11:34:56 +0000
Message-ID: <428805.c3124328463@nixpkgs.nixlore.dev>
In-Reply-To: <428805@nixpkgs.nixlore.dev>
References: <428805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428805#issuecomment-3124328463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428805`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16550598502

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 49 packages built:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.aiohttp-utils
- python312Packages.aiohttp-utils.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python312Packages.webtest-aiohttp
- python312Packages.webtest-aiohttp.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.aiohttp-utils
- python313Packages.aiohttp-utils.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- python313Packages.webtest-aiohttp
- python313Packages.webtest-aiohttp.dist
- tribler

---
### `aarch64-linux` (sandbox = true)

  :x: 10 packages failed to build:

- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist

  :white_check_mark: 39 packages built:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.aiohttp-utils
- python312Packages.aiohttp-utils.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python312Packages.webtest-aiohttp
- python312Packages.webtest-aiohttp.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.aiohttp-utils
- python313Packages.aiohttp-utils.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- python313Packages.webtest-aiohttp
- python313Packages.webtest-aiohttp.dist
- tribler

---

Error logs: `aarch64-linux`

python312Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages["release"])
>       assert releases[removed_release_key] is None
E       AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1753615913.701|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:33999
=============================== warnings summary ===============================
../../nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441
  /nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None
============= 1 failed, 60 passed, 1 warning in 232.43s (0:03:52) ==============</pre>

python313Packages.swh-journal
<pre>        # Retrieve messages
        consumed_messages = consume_messages(consumer, kafka_prefix, expected_messages)

        releases = dict(consumed_messages["release"])
>       assert releases[removed_release_key] is None
E       AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None

swh/journal/tests/test_kafka_writer.py:266: AssertionError
---------------------------- Captured stderr setup -----------------------------
%5|1753615912.810|MOCK|rdkafka#producer-104| [thrd:app]: Mock cluster enabled: original bootstrap.servers and security.protocol ignored and replaced with 127.0.0.1:44527
=============================== warnings summary ===============================
../../nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441
  /nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: asyncio_mode

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None
============= 1 failed, 60 passed, 1 warning in 228.11s (0:03:48) ==============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.aiohttp-utils
- python312Packages.aiohttp-utils.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python312Packages.webtest-aiohttp
- python312Packages.webtest-aiohttp.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.aiohttp-utils
- python313Packages.aiohttp-utils.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- python313Packages.webtest-aiohttp
- python313Packages.webtest-aiohttp.dist

---

Error logs: `x86_64-darwin`

python312Packages.webtest-aiohttp
<pre>WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=============================== warnings summary ===============================
../../../../../store/zm6c7lpiqnvg92978csmmkyckzianm6k-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5
  /nix/store/zm6c7lpiqnvg92978csmmkyckzianm6k-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5: DeprecationWarning: 'cgi' is deprecated and slated for removal in Python 3.13
    from cgi import parse_header

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_webtest_aiohttp.py::test_get - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_form - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_json - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_headers - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_params - PermissionError: [Errno 1] Operation not permitted
========================= 5 failed, 1 warning in 1.43s =========================
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10d5af4a0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10d611760>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10d5e0a40></pre>

python313Packages.webtest-aiohttp
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/764gn0gnb3zwih1vdv24zyyi7pf415fs-python3.13-aiohttp-3.12.14/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log call -------------------------------
WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=========================== short test summary info ============================
FAILED test_webtest_aiohttp.py::test_get - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_form - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_json - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_headers - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_params - PermissionError: [Errno 1] Operation not permitted
============================== 5 failed in 1.40s ===============================
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x1127e96a0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x1128d0b90>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x112727b10>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x112727610></pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.aiohttp-utils
- python312Packages.aiohttp-utils.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python312Packages.webtest-aiohttp
- python312Packages.webtest-aiohttp.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.aiohttp-utils
- python313Packages.aiohttp-utils.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- python313Packages.webtest-aiohttp
- python313Packages.webtest-aiohttp.dist

---

Error logs: `aarch64-darwin`

python312Packages.webtest-aiohttp
<pre>WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=============================== warnings summary ===============================
../../../../../store/sl52r7jrdmcfg8icdslaprz8c56c02jb-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5
  /nix/store/sl52r7jrdmcfg8icdslaprz8c56c02jb-python3.12-webob-1.8.9/lib/python3.12/site-packages/webob/compat.py:5: DeprecationWarning: 'cgi' is deprecated and slated for removal in Python 3.13
    from cgi import parse_header

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_webtest_aiohttp.py::test_get - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_form - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_json - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_headers - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_params - PermissionError: [Errno 1] Operation not permitted
========================= 5 failed, 1 warning in 0.69s =========================
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x1056397c0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10567a6c0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x1056794f0></pre>

python313Packages.webtest-aiohttp
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/vws8pi8291pmm9xxp5dakki129hn6lvs-python3.13-aiohttp-3.12.14/lib/python3.13/site-packages/aiohttp/test_utils.py:95: PermissionError
------------------------------ Captured log call -------------------------------
WARNING  aiodns:__init__.py:106 Failed to create DNS resolver channel with automatic monitoring of resolver configuration changes. Falling back to socket state callback: Failed to initialize c-ares channel
=========================== short test summary info ============================
FAILED test_webtest_aiohttp.py::test_get - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_form - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_post_json - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_headers - PermissionError: [Errno 1] Operation not permitted
FAILED test_webtest_aiohttp.py::test_params - PermissionError: [Errno 1] Operation not permitted
============================== 5 failed in 0.68s ===============================
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10766d6a0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x107a78b90>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10759fb10>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x10759f610></pre>
