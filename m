From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ledfx: 2.1.0 -> 2.1.8
Date: Wed, 06 May 2026 16:16:04 +0000
Message-ID: <512613.c4389993008@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613#issuecomment-4389993008
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512613`
Commit: [`715bd89da2dad927841aed7287b2e963ba7a9256`](https://github.com/NixOS/nixpkgs/commit/715bd89da2dad927841aed7287b2e963ba7a9256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/715bd89da2dad927841aed7287b2e963ba7a9256..pull/512613/head))
Merge: [`57acc0a0336ce6bda7cfe19b6d99657e9402d209`](https://github.com/NixOS/nixpkgs/commit/57acc0a0336ce6bda7cfe19b6d99657e9402d209)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25446766947

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- ledfx
- ledfx.dist
- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.audio-hotplug
- python313Packages.audio-hotplug.dist
- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.audio-hotplug
- python314Packages.audio-hotplug.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- ledfx
- ledfx.dist
- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.audio-hotplug
- python313Packages.audio-hotplug.dist
- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.audio-hotplug
- python314Packages.audio-hotplug.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.lifx-async
- python313Packages.lifx-async.dist
- python313Packages.lifx-emulator-core
- python313Packages.lifx-emulator-core.dist
- python313Packages.pyflac
- python313Packages.pyflac.dist
- python314Packages.lifx-async
- python314Packages.lifx-async.dist
- python314Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core.dist
- python314Packages.pyflac
- python314Packages.pyflac.dist

  :white_check_mark: 10 packages built:

- python313Packages.aubio-ledfx
- python313Packages.aubio-ledfx.dist
- python313Packages.pyfastnoiselite
- python313Packages.pyfastnoiselite.dist
- python313Packages.samplerate-ledfx
- python313Packages.samplerate-ledfx.dist
- python314Packages.aubio-ledfx
- python314Packages.aubio-ledfx.dist
- python314Packages.pyfastnoiselite
- python314Packages.pyfastnoiselite.dist

---

Error logs: `aarch64-darwin`

python313Packages.lifx-emulator-core
<pre>
tests/test_server.py:18: PermissionError
=========================== short test summary info ============================
FAILED tests/test_server.py::TestServerLifecycle::test_server_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestServerLifecycle::test_server_stop - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestServerLifecycle::test_server_stop_without_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestProtocolClass::test_protocol_connection_made - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestProtocolClass::test_protocol_datagram_received - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceDiscovery::test_discover_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestColorControl::test_set_color - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestColorControl::test_set_power - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestMultiZone::test_get_multizone_colors - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestMultiZone::test_set_multizone_colors - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestTile::test_get_tile_chain - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestTile::test_get_tile_zones - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceInfo::test_get_version - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceInfo::test_set_label - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestErrorConditions::test_packet_to_unknown_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestErrorConditions::test_infrared_on_non_ir_device - PermissionError: [Errno 1] Operation not permitted
=================== 5 failed, 659 passed, 11 errors in 3.04s ===================</pre>

python313Packages.pyflac
<pre>               **kwargs).stdout
               ^^^^^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...&lt;5 lines&gt;...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 1991, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;sysctl&#x27;

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.lifx-emulator-core
<pre>
tests/test_server.py:18: PermissionError
=========================== short test summary info ============================
FAILED tests/test_server.py::TestServerLifecycle::test_server_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestServerLifecycle::test_server_stop - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestServerLifecycle::test_server_stop_without_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestProtocolClass::test_protocol_connection_made - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::TestProtocolClass::test_protocol_datagram_received - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceDiscovery::test_discover_devices - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestColorControl::test_set_color - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestColorControl::test_set_power - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestMultiZone::test_get_multizone_colors - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestMultiZone::test_set_multizone_colors - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestTile::test_get_tile_chain - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestTile::test_get_tile_zones - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceInfo::test_get_version - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestDeviceInfo::test_set_label - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestErrorConditions::test_packet_to_unknown_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_integration.py::TestErrorConditions::test_infrared_on_non_ir_device - PermissionError: [Errno 1] Operation not permitted
=================== 5 failed, 659 passed, 11 errors in 2.43s ===================</pre>

python314Packages.pyflac
<pre>               **kwargs).stdout
               ^^^^^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/subprocess.py&quot;, line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/subprocess.py&quot;, line 1038, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...&lt;5 lines&gt;...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/subprocess.py&quot;, line 1989, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;sysctl&#x27;

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
