From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydevccu: 0.2.3 -> 0.2.4
Date: Thu, 07 May 2026 16:06:59 +0000
Message-ID: <512276.c4398819964@nixpkgs.nixlore.dev>
In-Reply-To: <512276@nixpkgs.nixlore.dev>
References: <512276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512276#issuecomment-4398819964
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512276`
Commit: [`b85b73628b4a69c597de0d50d30e4432535526d2`](https://github.com/NixOS/nixpkgs/commit/b85b73628b4a69c597de0d50d30e4432535526d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b85b73628b4a69c597de0d50d30e4432535526d2..pull/512276/head))
Merge: [`106f0e35f271a979e82c023e866ccbeb92411bba`](https://github.com/NixOS/nixpkgs/commit/106f0e35f271a979e82c023e866ccbeb92411bba)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25507114424

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- home-assistant-custom-components.homematicip_local
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.aiohomematic-config.dist
- python314Packages.aiohomematic.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydevccu
- python313Packages.pydevccu.dist
- python314Packages.pydevccu
- python314Packages.pydevccu.dist

---

Error logs: `x86_64-linux`

python314Packages.aiohomematic
<pre>      self.sock = self._create_connection(
                  ~~~~~~~~~~~~~~~~~~~~~~~^
          (self.host,self.port), self.timeout, self.source_address)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/socket.py&quot;, line 870, in create_connection
      raise exceptions[0]
    File &quot;/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/socket.py&quot;, line 855, in create_connection
      sock.connect(sa)
      ~~~~~~~~~~~~^^^^
  ConnectionRefusedError: [Errno 111] Connection refused

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_central_pydevccu.py::TestCentralPyDevCCU::test_central_full - assert 399 == 398
FAILED tests/test_central_pydev_openccu.py::TestCentralPyDevOpenCCU::test_central_full - assert 399 == 398
====== 2 failed, 3832 passed, 1 skipped, 19 warnings in 268.98s (0:04:28) ======</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- home-assistant-custom-components.homematicip_local
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.aiohomematic-config.dist
- python314Packages.aiohomematic.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydevccu
- python313Packages.pydevccu.dist
- python314Packages.pydevccu
- python314Packages.pydevccu.dist

---

Error logs: `aarch64-linux`

python314Packages.aiohomematic
<pre>      self.sock = self._create_connection(
                  ~~~~~~~~~~~~~~~~~~~~~~~^
          (self.host,self.port), self.timeout, self.source_address)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/socket.py&quot;, line 870, in create_connection
      raise exceptions[0]
    File &quot;/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/socket.py&quot;, line 855, in create_connection
      sock.connect(sa)
      ~~~~~~~~~~~~^^^^
  ConnectionRefusedError: [Errno 111] Connection refused

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_central_pydevccu.py::TestCentralPyDevCCU::test_central_full - assert 399 == 398
FAILED tests/test_central_pydev_openccu.py::TestCentralPyDevOpenCCU::test_central_full - assert 399 == 398
====== 2 failed, 3832 passed, 1 skipped, 19 warnings in 179.55s (0:02:59) ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.pydevccu
- python313Packages.pydevccu.dist
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.aiohomematic-config.dist
- python314Packages.aiohomematic.dist
- python314Packages.pydevccu
- python314Packages.pydevccu.dist

---

Error logs: `aarch64-darwin`

python313Packages.pydevccu
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_virtual_ccu.py::TestVirtualCCUDefaults::test_setup_defaults_flag - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_homegear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_openccu - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_ccu - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUState::test_state_manager_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUState::test_session_manager_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_system_variable - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_room - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_function - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_list_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_supported_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_get_xml_rpc_functions - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDefaults::test_setup_default_state_method - PermissionError: [Errno 1] Operation not permitted
=================== 2 failed, 126 passed, 13 errors in 1.59s ===================</pre>

python314Packages.pydevccu
<pre>E       PermissionError: [Errno 1] Operation not permitted

/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_virtual_ccu.py::TestVirtualCCUDefaults::test_setup_defaults_flag - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_homegear - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_openccu - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUStartStop::test_start_stop_ccu - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUState::test_state_manager_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUState::test_session_manager_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_system_variable - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_room - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUConvenienceMethods::test_add_function - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_list_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_supported_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDevices::test_get_xml_rpc_functions - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_virtual_ccu.py::TestVirtualCCUDefaults::test_setup_default_state_method - PermissionError: [Errno 1] Operation not permitted
=================== 2 failed, 126 passed, 13 errors in 1.83s ===================</pre>
