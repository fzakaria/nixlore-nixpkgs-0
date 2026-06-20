From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus: 3.12.1 -> 3.13.1
Date: Sat, 20 Jun 2026 03:42:15 +0000
Message-ID: <532777.c4756275976@nixpkgs.nixlore.dev>
In-Reply-To: <532777@nixpkgs.nixlore.dev>
References: <532777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532777#issuecomment-4756275976
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532777`
Commit: `7306b17c1b12441448d6540408d0b0974fba4f39`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.pystiebeleltron
- python314Packages.pystiebeleltron
- tests.home-assistant-components.stiebel_eltron

  :white_check_mark: 21 packages built:

- expliot
- home-assistant-custom-components.solax_modbus
- home-assistant-custom-components.systemair
- pdudaemon
- python313Packages.pyiskra
- python313Packages.pymodbus
- python313Packages.pysaunum
- python313Packages.pysmarty2
- python313Packages.python-dali
- python313Packages.python-qube-heatpump
- python314Packages.pyiskra
- python314Packages.pymodbus
- python314Packages.pysaunum
- python314Packages.pysmarty2
- python314Packages.python-dali
- python314Packages.python-qube-heatpump
- tests.home-assistant-components.hr_energy_qube
- tests.home-assistant-components.iskra
- tests.home-assistant-components.modbus
- tests.home-assistant-components.saunum
- tests.home-assistant-components.smarty

---

python313Packages.pystiebeleltron
<pre>      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/test/mock_modbus_server.py&quot;, line 111, in stop_async_server
      ServerStop()
      ~~~~~~~~~~^^
    File &quot;/nix/store/56lvc5w24krrhin9p4gy059395ml0cj6-python3.13-pymodbus-3.13.1/lib/python3.13/site-packages/pymodbus/server/startstop.py&quot;, line 163, in ServerStop
      raise RuntimeError(&quot;Modbus server not running.&quot;)
  RuntimeError: Modbus server not running.

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_read - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_write - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_operation - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_humidity - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses - assert False
=================== 9 passed, 2 warnings, 5 errors in 3.63s ====================</pre>

python314Packages.pystiebeleltron
<pre>      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/test/mock_modbus_server.py&quot;, line 111, in stop_async_server
      ServerStop()
      ~~~~~~~~~~^^
    File &quot;/nix/store/hjhd11in4va8fshjyjwhbj5sfybx858z-python3.14-pymodbus-3.13.1/lib/python3.14/site-packages/pymodbus/server/startstop.py&quot;, line 163, in ServerStop
      raise RuntimeError(&quot;Modbus server not running.&quot;)
  RuntimeError: Modbus server not running.

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_read - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_temperature_write - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_operation - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_humidity - assert False
ERROR test/test_pystiebeleltron.py::TestStiebelEltronApi::test_statuses - assert False
=================== 9 passed, 2 warnings, 5 errors in 3.01s ====================</pre>
