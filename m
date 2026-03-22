From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus-repl: add tabulate to pythonRelaxDeps
Date: Sun, 22 Mar 2026 21:12:32 +0000
Message-ID: <502304.c4106997609@nixpkgs.nixlore.dev>
In-Reply-To: <502304@nixpkgs.nixlore.dev>
References: <502304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502304#issuecomment-4106997609
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502304`
Commit: [`9894b0ce50b3cc367ccc43bc83932ad1538b449b`](https://github.com/NixOS/nixpkgs/commit/9894b0ce50b3cc367ccc43bc83932ad1538b449b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9894b0ce50b3cc367ccc43bc83932ad1538b449b..pull/502304/head))
Merge: [`4746c4ccf62328256cd946f73d6c699a1cd899f4`](https://github.com/NixOS/nixpkgs/commit/4746c4ccf62328256cd946f73d6c699a1cd899f4)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23412215464

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- expliot
- expliot.dist

  :white_check_mark: 30 packages built:

- home-assistant-custom-components.solax_modbus
- home-assistant-custom-components.systemair
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus-repl
- python313Packages.pymodbus-repl.dist
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist
- python314Packages.pyiskra
- python314Packages.pyiskra.dist
- python314Packages.pymodbus
- python314Packages.pymodbus-repl
- python314Packages.pymodbus-repl.dist
- python314Packages.pymodbus.dist
- python314Packages.pysmarty2
- python314Packages.pysmarty2.dist
- python314Packages.pystiebeleltron
- python314Packages.pystiebeleltron.dist
- python314Packages.python-dali
- python314Packages.python-dali.dist
- tests.home-assistant-component-tests.iskra
- tests.home-assistant-component-tests.modbus
- tests.home-assistant-component-tests.smarty
- tests.home-assistant-component-tests.stiebel_eltron

---

Error logs: `x86_64-linux`

expliot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built expliot-0.11.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/expliot-0.11.1...OK
Repacking wheel as ./expliot-0.11.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for expliot-0.11.1-py3-none-any.whl
  - cmd2&lt;3.0.0,&gt;=2.4.3 not satisfied by version 3.2.1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- expliot
- expliot.dist

  :white_check_mark: 30 packages built:

- home-assistant-custom-components.solax_modbus
- home-assistant-custom-components.systemair
- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus-repl
- python313Packages.pymodbus-repl.dist
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist
- python314Packages.pyiskra
- python314Packages.pyiskra.dist
- python314Packages.pymodbus
- python314Packages.pymodbus-repl
- python314Packages.pymodbus-repl.dist
- python314Packages.pymodbus.dist
- python314Packages.pysmarty2
- python314Packages.pysmarty2.dist
- python314Packages.pystiebeleltron
- python314Packages.pystiebeleltron.dist
- python314Packages.python-dali
- python314Packages.python-dali.dist
- tests.home-assistant-component-tests.iskra
- tests.home-assistant-component-tests.modbus
- tests.home-assistant-component-tests.smarty
- tests.home-assistant-component-tests.stiebel_eltron

---

Error logs: `aarch64-linux`

expliot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built expliot-0.11.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/expliot-0.11.1...OK
Repacking wheel as ./expliot-0.11.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for expliot-0.11.1-py3-none-any.whl
  - cmd2&lt;3.0.0,&gt;=2.4.3 not satisfied by version 3.2.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python314Packages.pystiebeleltron
- python314Packages.pystiebeleltron.dist

  :white_check_mark: 20 packages built:

- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus-repl
- python313Packages.pymodbus-repl.dist
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist
- python314Packages.pyiskra
- python314Packages.pyiskra.dist
- python314Packages.pymodbus
- python314Packages.pymodbus-repl
- python314Packages.pymodbus-repl.dist
- python314Packages.pymodbus.dist
- python314Packages.pysmarty2
- python314Packages.pysmarty2.dist
- python314Packages.python-dali
- python314Packages.python-dali.dist

---

Error logs: `x86_64-darwin`

python313Packages.pystiebeleltron
<pre>  RuntimeError: Event loop is closed

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses
  /nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/threadexception.py:74: RuntimeWarning: coroutine &#x27;ServerAsyncStop&#x27; was never awaited
    del errors, meta, hook_error
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_read - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_write - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_operation - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_humidity - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses - assert False
=================== 2 passed, 3 warnings, 5 errors in 1.67s ====================</pre>

python314Packages.pystiebeleltron
<pre>  RuntimeError: Event loop is closed

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses
  /nix/store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/threadexception.py:74: RuntimeWarning: coroutine &#x27;ServerAsyncStop&#x27; was never awaited
    del errors, meta, hook_error
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_read - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_write - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_operation - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_humidity - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses - assert False
=================== 2 passed, 3 warnings, 5 errors in 1.48s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 20 packages failed to build:

- python313Packages.pyiskra
- python313Packages.pyiskra.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist
- python314Packages.pyiskra
- python314Packages.pyiskra.dist
- python314Packages.pymodbus
- python314Packages.pymodbus.dist
- python314Packages.pysmarty2
- python314Packages.pysmarty2.dist
- python314Packages.pystiebeleltron
- python314Packages.pystiebeleltron.dist
- python314Packages.python-dali
- python314Packages.python-dali.dist

  :white_check_mark: 4 packages built:

- python313Packages.pymodbus-repl
- python313Packages.pymodbus-repl.dist
- python314Packages.pymodbus-repl
- python314Packages.pymodbus-repl.dist

---

Error logs: `aarch64-darwin`

python313Packages.pymodbus
<pre>      return future.result()
             ~~~~~~~~~~~~~^^
    File &quot;/nix/build/nix-4995-892132550/source/pymodbus/server/startstop.py&quot;, line 32, in StartAsyncTcpServer
      await ModbusTcpServer(context, **kwargs).serve_forever()
    File &quot;/nix/build/nix-4995-892132550/source/pymodbus/server/base.py&quot;, line 88, in serve_forever
      raise RuntimeError(&quot;Could not start listen, please check address.&quot;)
  RuntimeError: Could not start listen, please check address.

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 3 durations ==============================
3.01s call     test/client/test_client_sync.py::TestSyncClientSerial::test_serial_client_recv
3.01s call     test/client/test_client_sync.py::TestSyncClientSerial::test_basic_sync_serial_client
1.52s call     test/transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TCP-localhost]
=========================== short test summary info ============================
FAILED server/test_startstop.py::TestStartStopServer::test_ServerStop - RuntimeError: Event loop is closed
============ 1 failed, 1584 passed, 5 warnings in 75.26s (0:01:15) =============</pre>

python314Packages.pymodbus
<pre>WARNING  pymodbus.logging:transport.py:274 Failed to start server [Errno 48] error while attempting to bind on address (&#x27;::1&#x27;, 7506, 0, 0): [errno 48] address already in use
=============================== warnings summary ===============================
../../../../store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428
../../../../store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428
../../../../store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428
../../../../store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428
  /nix/store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 3 durations ==============================
3.01s call     test/client/test_client_sync.py::TestSyncClientSerial::test_serial_client_recv
3.01s call     test/client/test_client_sync.py::TestSyncClientSerial::test_basic_sync_serial_client
1.52s call     test/transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TLS-localhost]
=========================== short test summary info ============================
FAILED transport/test_comm.py::TestTransportComm::test_listen[CommType.TCP-localhost] - assert False
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TCP-localhost] - assert None
FAILED transport/test_reconnect.py::TestTransportReconnect::test_listen_disconnect[CommType.TLS-localhost] - assert None
============ 3 failed, 1582 passed, 4 warnings in 75.48s (0:01:15) =============</pre>
