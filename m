From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grpcio-tools: fix build
Date: Tue, 10 Feb 2026 22:07:47 +0000
Message-ID: <489159.c3880994820@nixpkgs.nixlore.dev>
In-Reply-To: <489159@nixpkgs.nixlore.dev>
References: <489159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489159#issuecomment-3880994820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489159`
Commit: `bf051c4b0202311ee8edf30cdebc7e9399078e73`

---
### `x86_64-linux`

  :x: 86 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- exo
- exo.dist
- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- librelane
- librelane.dist
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kicad-python
- python314Packages.kicad-python.dist
- python314Packages.labgrid
- python314Packages.labgrid.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.protoletariat
- python314Packages.protoletariat.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.yolink
- vllm
- vllm.dist

  :white_check_mark: 87 packages built:

- lndmanage
- lndmanage.dist
- meshtasticd
- mypy-protobuf (python313Packages.mypy-protobuf)
- mypy-protobuf.dist (python313Packages.mypy-protobuf.dist)
- opensnitch-ui
- opensnitch-ui.dist
- python-matter-server
- python-matter-server.dist
- python313Packages.a2a-sdk
- python313Packages.a2a-sdk.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.envoy-data-plane
- python313Packages.envoy-data-plane.dist
- python313Packages.grpcio-tools
- python313Packages.grpcio-tools.dev
- python313Packages.grpcio-tools.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.labgrid
- python313Packages.labgrid.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python313Packages.qdrant-client
- python313Packages.qdrant-client.dist
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.skein
- python313Packages.skein.dist
- python314Packages.a2a-sdk
- python314Packages.a2a-sdk.dist
- python314Packages.apache-beam
- python314Packages.apache-beam.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.dask-yarn
- python314Packages.dask-yarn.dist
- python314Packages.envoy-data-plane
- python314Packages.envoy-data-plane.dist
- python314Packages.grpcio-tools
- python314Packages.grpcio-tools.dev
- python314Packages.grpcio-tools.dist
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-clusters.dist
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-core.dist
- python314Packages.home-assistant-chip-wheels
- python314Packages.mypy-protobuf
- python314Packages.mypy-protobuf.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- python314Packages.qdrant-client
- python314Packages.qdrant-client.dist
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.skein
- python314Packages.skein.dist
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.matter
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- warpinator

---

Error logs: `x86_64-linux`

home-assistant
<pre>  File &quot;/nix/store/bv5asx6w49wahr1q5v5z2z9hrs61fxdg-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1160, in _thread_receiver
    msg = Message.from_io(io)
  File &quot;/nix/store/bv5asx6w49wahr1q5v5z2z9hrs61fxdg-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 567, in from_io
    header = io.read(9)  # type 1, channel 4, payload 4
  File &quot;/nix/store/bv5asx6w49wahr1q5v5z2z9hrs61fxdg-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 534, in read
    data = self._read(numbytes - len(buf))
+++++++++++++++++++++++++++++++++++ Timeout ++++++++++++++++++++++++++++++++++++
----------------------------- Captured stderr call -----------------------------
INFO:asyncio:execute program &#x27;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13&#x27;: &lt;_UnixSubprocessTransport pid=14184 running stdout=&lt;_UnixReadPipeTransport fd=22 polling&gt;&gt;
------------------------------ Captured log call -------------------------------
2026-02-10 20:40:16.550 INFO     MainThread asyncio:base_events.py:1806 execute program &#x27;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13&#x27;: &lt;_UnixSubprocessTransport pid=14184 running stdout=&lt;_UnixReadPipeTransport fd=22 polling&gt;&gt;
--------------------------- Captured stderr teardown ---------------------------
INFO:asyncio:&lt;_UnixReadPipeTransport fd=22 polling&gt; was closed by peer
INFO:asyncio:&lt;_UnixSubprocessTransport pid=14184 running stdout=&lt;_UnixReadPipeTransport closed fd=22 closed&gt;&gt; exited with return code 0
---------------------------- Captured log teardown -----------------------------
2026-02-10 20:40:39.265 INFO     MainThread asyncio:unix_events.py:570 &lt;_UnixReadPipeTransport fd=22 polling&gt; was closed by peer
2026-02-10 20:40:39.266 INFO     MainThread asyncio:base_subprocess.py:236 &lt;_UnixSubprocessTransport pid=14184 running stdout=&lt;_UnixReadPipeTransport closed fd=22 closed&gt;&gt; exited with return code 0
=========================== short test summary info ============================
FAILED tests/test_bootstrap.py::test_bootstrap_does_not_preimport_stage_1_integrations - Failed: Timeout (&gt;20.0s) from pytest-timeout.
============ 1 failed, 6732 passed, 2 skipped in 377.61s (0:06:17) =============</pre>

python313Packages.protoletariat
<pre>
        service_module_types_lines = service_module_types.read_text().splitlines()
        assert &quot;import no_imports_service_pb2&quot; not in service_module_types_lines
&gt;       assert &quot;from . import no_imports_service_pb2&quot; in service_module_types_lines
E       assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by mypy-protobuf.  Do not edit manually!&#x27;, &#x27;isort:skip_file&#x27;, &#x27;&quot;&quot;&quot;&#x27;, &#x27;from collections import abc as _abc&#x27;, &#x27;from grpc import aio as _aio&#x27;, ...]

protoletariat/tests/test_fix_imports.py:178: AssertionError
----------------------------- Captured stderr call -----------------------------
Writing mypy to no_imports_service_pb2.pyi
Writing mypy to no_imports_service_pb2_grpc.pyi
Writing mypy to no_imports_service_pb2.pyi
Writing mypy to no_imports_service_pb2_grpc.pyi
=========================== short test summary info ============================
FAILED protoletariat/tests/test_fix_imports.py::test_grpc[imports_service_grpc_io_tools-_] - assert 0 == 1
FAILED protoletariat/tests/test_fix_imports.py::test_grpc[imports_service_grpc_io_tools--] - assert 0 == 1
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts0] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts1] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts2] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts3] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
============= 6 failed, 42 passed, 38 skipped in 90.33s (0:01:30) ==============</pre>

python314Packages.labgrid
<pre>E               0: re.compile(b&#x27;coordinator is unavailable&#x27;)

/nix/store/y28gi0cndsix2p7b8w6nzg9y76qc26yw-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
----------------------------- Captured stderr call -----------------------------
I0000 00:00:1770752468.007465     876 fork_posix.cc:71] Other threads are currently calling into gRPC, skipping fork() handlers
=============================== warnings summary ===============================
tests/test_client.py: 155 warnings
tests/test_coordinator.py: 15 warnings
tests/test_fixtures.py: 9 warnings
tests/test_flags.py: 6 warnings
tests/test_remote.py: 5 warnings
tests/test_steplogger.py: 1 warning
  /nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/pty.py:66: DeprecationWarning: This process (pid=876) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fixtures.py::test_help - AssertionError: assert b&#x27;--lg-coordinator=COORDINATOR_ADDRESS&#x27; in b&#x27;\x1b[1;...
FAILED tests/test_remote.py::test_exporter_start_coordinator_unreachable - pexpect.exceptions.TIMEOUT: Timeout exceeded.
= 2 failed, 320 passed, 51 skipped, 4 deselected, 191 warnings in 1526.68s (0:25:26) =</pre>

python314Packages.protoletariat
<pre>
        service_module_types_lines = service_module_types.read_text().splitlines()
        assert &quot;import no_imports_service_pb2&quot; not in service_module_types_lines
&gt;       assert &quot;from . import no_imports_service_pb2&quot; in service_module_types_lines
E       assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by mypy-protobuf.  Do not edit manually!&#x27;, &#x27;isort:skip_file&#x27;, &#x27;&quot;&quot;&quot;&#x27;, &#x27;from collections import abc as _abc&#x27;, &#x27;from grpc import aio as _aio&#x27;, ...]

protoletariat/tests/test_fix_imports.py:178: AssertionError
----------------------------- Captured stderr call -----------------------------
Writing mypy to no_imports_service_pb2.pyi
Writing mypy to no_imports_service_pb2_grpc.pyi
Writing mypy to no_imports_service_pb2.pyi
Writing mypy to no_imports_service_pb2_grpc.pyi
=========================== short test summary info ============================
FAILED protoletariat/tests/test_fix_imports.py::test_grpc[imports_service_grpc_io_tools-_] - assert 0 == 1
FAILED protoletariat/tests/test_fix_imports.py::test_grpc[imports_service_grpc_io_tools--] - assert 0 == 1
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts0] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts1] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts2] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
FAILED protoletariat/tests/test_fix_imports.py::test_grpc_no_imports[no_imports_service_grpc_io_tools-no_imports_service_texts3] - assert &#x27;from . import no_imports_service_pb2&#x27; in [&#x27;&quot;&quot;&quot;&#x27;, &#x27;@generated by myp...
============= 6 failed, 42 passed, 38 skipped in 76.30s (0:01:16) ==============</pre>

tests.home-assistant-component-tests.plaato
<pre>                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/setup.py&quot;, line 248, in _async_process_dependencies
    results = await asyncio.gather(*dependencies_tasks.values())
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File &quot;/build/source/homeassistant/core.py&quot;, line 1156, in async_stop
    async with asyncio.timeout(0.1):
               ~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/timeouts.py&quot;, line 116, in __aexit__
    raise TimeoutError from exc_val
TimeoutError
--------------------------- snapshot report summary ----------------------------
28 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/plaato/test_config_flow.py::test_show_config_form_validate_webhook - asyncio.exceptions.InvalidStateError: invalid state
========================= 13 passed, 1 error in 37.96s =========================</pre>
