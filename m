From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudevents: skip pydantic v1 tests on python 3.14
Date: Sun, 17 May 2026 11:19:26 +0000
Message-ID: <520968.c4470408904@nixpkgs.nixlore.dev>
In-Reply-To: <520968@nixpkgs.nixlore.dev>
References: <520968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520968#issuecomment-4470408904
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520968`
Commit: `429e2d88fb5f6594439304f57e0f1fdf41fc520a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.functions-framework
- python314Packages.functions-framework.dist

  :white_check_mark: 2 packages built:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.functions-framework
- python314Packages.functions-framework.dist

  :white_check_mark: 2 packages built:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python314Packages.cloudevents
- python314Packages.cloudevents.dist
- python314Packages.functions-framework
- python314Packages.functions-framework.dist

---

Error logs: `x86_64-linux`

python314Packages.functions-framework
<pre>  /build/source/tests/test_timeouts.py:174: PytestWarning: Value of environment variable THREADS type should be str, but got 1 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;THREADS&quot;, 1)

tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout
  /build/source/tests/test_timeouts.py:206: PytestWarning: Value of environment variable WORKERS type should be str, but got 2 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;WORKERS&quot;, 2)

tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout
  /build/source/tests/test_timeouts.py:207: PytestWarning: Value of environment variable THREADS type should be str, but got 1 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;THREADS&quot;, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_timeouts.py::test_no_timeout_allows_request_processing_to_finish - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_but_not_threaded_timeout_enabled_does_not_kill - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_and_threaded_timeout_enabled_kills - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_and_threaded_timeout_enabled_but_timeout_not_exceeded_doesnt_kill - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_sync_worker_kills_on_timeout - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
=========== 6 failed, 280 passed, 1 deselected, 56 warnings in 5.16s ===========</pre>

---

Error logs: `aarch64-linux`

python314Packages.functions-framework
<pre>  /build/source/tests/test_timeouts.py:174: PytestWarning: Value of environment variable THREADS type should be str, but got 1 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;THREADS&quot;, 1)

tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout
  /build/source/tests/test_timeouts.py:206: PytestWarning: Value of environment variable WORKERS type should be str, but got 2 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;WORKERS&quot;, 2)

tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout
  /build/source/tests/test_timeouts.py:207: PytestWarning: Value of environment variable THREADS type should be str, but got 1 (type: int); converted to str implicitly
    monkeypatch.setenv(&quot;THREADS&quot;, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_timeouts.py::test_no_timeout_allows_request_processing_to_finish - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_but_not_threaded_timeout_enabled_does_not_kill - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_and_threaded_timeout_enabled_kills - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_and_threaded_timeout_enabled_but_timeout_not_exceeded_doesnt_kill - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_sync_worker_kills_on_timeout - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
FAILED tests/test_timeouts.py::test_timeout_sync_worker_does_not_kill_if_less_than_timeout - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Flask.__init__.&lt;...
=========== 6 failed, 280 passed, 1 deselected, 56 warnings in 7.07s ===========</pre>
