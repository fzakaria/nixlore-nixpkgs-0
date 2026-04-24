From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ledfx: 2.1.0 -> 2.1.8
Date: Fri, 24 Apr 2026 23:39:58 +0000
Message-ID: <512613.c4317050804@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613#issuecomment-4317050804
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512613`
Commit: [`d89243c953819486bfe8093bda372d781c610797`](https://github.com/NixOS/nixpkgs/commit/d89243c953819486bfe8093bda372d781c610797) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d89243c953819486bfe8093bda372d781c610797..pull/512613/head))
Merge: [`05c2339f149da4eff0c09bae43f9b0628b1d73f2`](https://github.com/NixOS/nixpkgs/commit/05c2339f149da4eff0c09bae43f9b0628b1d73f2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24916638938

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.samplerate-ledfx
- python314Packages.samplerate-ledfx.dist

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

Error logs: `x86_64-linux`

python314Packages.samplerate-ledfx
<pre>FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_release_quality - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_small_data - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_large_data_threading - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_release_gil_parameter - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_metrics_report - ValueError: cannot resize an array that may be referenced by another object.
================= 93 failed, 98 passed, 40 warnings in 27.10s ==================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.samplerate-ledfx
- python314Packages.samplerate-ledfx.dist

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

Error logs: `aarch64-linux`

python314Packages.samplerate-ledfx
<pre>FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_release_quality - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_small_data - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_large_data_threading - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_release_gil_parameter - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_metrics_report - ValueError: cannot resize an array that may be referenced by another object.
================= 93 failed, 98 passed, 40 warnings in 13.05s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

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
- python314Packages.samplerate-ledfx
- python314Packages.samplerate-ledfx.dist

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
=================== 5 failed, 659 passed, 11 errors in 3.16s ===================</pre>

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
=================== 5 failed, 659 passed, 11 errors in 2.20s ===================</pre>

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

python314Packages.samplerate-ledfx
<pre>FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resample_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_fastest-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_medium-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-2] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-4] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-6] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_resampler_process_gil_release_parallel[sinc_best-8] - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_release_quality - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_small_data - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_conditional_gil_release_large_data_threading - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_release_gil_parameter - ValueError: cannot resize an array that may be referenced by another object.
FAILED tests/test_threading_performance.py::test_gil_metrics_report - ValueError: cannot resize an array that may be referenced by another object.
============ 91 failed, 98 passed, 2 skipped, 40 warnings in 11.64s ============</pre>
