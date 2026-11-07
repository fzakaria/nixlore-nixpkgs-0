From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.4.7 -> 2.5.1
Date: Sat, 07 Nov 2026 14:14:03 +0000
Message-ID: <581514.c6708029512@nixpkgs.nixlore.dev>
In-Reply-To: <581514@nixpkgs.nixlore.dev>
References: <581514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581514#issuecomment-6708029512
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581514 --checkout commit`
Commit: `566c2b1d790c856bbd31fd7f3f8bf0a3d49da7f6`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- opshin

  ❌ 5 packages failed to build:

- fava-investor
- cgt-calc
- python313Packages.fava-investor
- python313Packages.torchrl
- python314Packages.fava-investor

  ✅ 86 packages built:

- markdown-anki-decks
- makejinja
- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.bellows
- python313Packages.einx
- octoprint
- python313Packages.frozendict
- python313Packages.genanki
- python313Packages.formatron
- python313Packages.conda
- python313Packages.native-sparse-attention-pytorch
- python313Packages.nixpkgs-updaters-library
- python313Packages.pyld
- mediagoblin
- python313Packages.qiskit-finance
- python313Packages.pybids
- python313Packages.compressed-tensors
- python313Packages.universal-silabs-flasher
- python313Packages.templateflow
- python313Packages.bsuite
- python313Packages.x-transformers
- python313Packages.yfinance
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python314Packages.bellows
- python313Packages.niworkflows
- python314Packages.bsuite
- python314Packages.conda
- python313Packages.vllm
- python314Packages.einx
- python314Packages.frozendict
- python314Packages.genanki
- python314Packages.formatron
- python314Packages.native-sparse-attention-pytorch
- python314Packages.niworkflows
- python314Packages.pybids
- python314Packages.pyld
- python313Packages.kserve
- python314Packages.compressed-tensors
- python314Packages.nixpkgs-updaters-library
- python313Packages.vmas
- python314Packages.qiskit-finance
- python314Packages.universal-silabs-flasher
- python314Packages.yfinance
- python314Packages.zha
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python314Packages.x-transformers
- python314Packages.zha-quirks
- python314Packages.templateflow
- python313Packages.shimmy
- tests.home-assistant-components.esphome
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- python314Packages.vmas
- tests.home-assistant-components.backup
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.analytics
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.otbr
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.zha
- zigpy-cli
- python314Packages.shimmy
- tests.home-assistant-components.http
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- vllm
- tests.home-assistant-components.matter

---

Error logs: `x86_64-linux`

fava-investor
<pre>E   ? ^
E
E   + [&#x27;asset_type    amount    percentage&#x27;,
E   ? ^
E
E      &#x27;------------  --------  ------------&#x27;,
E      &#x27;Total    200    100.0%&#x27;,
E   -  &#x27;unknown    200    100.0%&#x27;]
E   ?                            ^
E
E   +  &#x27;unknown    200    100.0%&#x27;,
E   ?                            ^
E
E   +  &#x27;Warning: skipping negative balance: -200 USD&#x27;,
E   +  &#x27;Warning: BNCT asset_allocation_* metadata does not add up to 100%. Padding &#x27;
E   +  &quot;with &#x27;unknown&#x27;.&quot;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_specified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [1...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_unspecified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [2...
================== 2 failed, 14 passed, 2 deselected in 1.86s ==================</pre>

cgt-calc
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/nbnf187dbaakxdif556nwsys2271qvcr-update-uv-build-requirement.patch
patching file pyproject.toml
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14):
	uv_build&lt;0.12.0,&gt;=0.8.23
		wanted: &lt;0.12.0,&gt;=0.8.23
		found: 0.12.5</pre>

python313Packages.fava-investor
<pre>E   ? ^
E
E   + [&#x27;asset_type    amount    percentage&#x27;,
E   ? ^
E
E      &#x27;------------  --------  ------------&#x27;,
E      &#x27;Total    200    100.0%&#x27;,
E   -  &#x27;unknown    200    100.0%&#x27;]
E   ?                            ^
E
E   +  &#x27;unknown    200    100.0%&#x27;,
E   ?                            ^
E
E   +  &#x27;Warning: skipping negative balance: -200 USD&#x27;,
E   +  &#x27;Warning: BNCT asset_allocation_* metadata does not add up to 100%. Padding &#x27;
E   +  &quot;with &#x27;unknown&#x27;.&quot;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_specified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [1...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_unspecified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [2...
================== 2 failed, 14 passed, 2 deselected in 1.81s ==================</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TokenizerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnaryTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnityMLAgentsEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnsqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VC1TransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPRewardTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecGymEnvTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormV2Config] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[WriterConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/test_collectors.py::TestCollectorGeneric::test_async_env_that_errors_with_healthy_worker - ValueError: Cannot close a process while it is still running. You should fi...
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_parent_replay_write_and_post_collect_hook[True-multiprocessing-queue-1-True-1] - assert not True
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
= 7 failed, 24847 passed, 3406 skipped, 69 xfailed, 43386 warnings, 29 rerun in 3664.93s (1:01:04) =</pre>

python314Packages.fava-investor
<pre>E   ? ^
E
E   + [&#x27;asset_type    amount    percentage&#x27;,
E   ? ^
E
E      &#x27;------------  --------  ------------&#x27;,
E      &#x27;Total    200    100.0%&#x27;,
E   -  &#x27;unknown    200    100.0%&#x27;]
E   ?                            ^
E
E   +  &#x27;unknown    200    100.0%&#x27;,
E   ?                            ^
E
E   +  &#x27;Warning: skipping negative balance: -200 USD&#x27;,
E   +  &#x27;Warning: BNCT asset_allocation_* metadata does not add up to 100%. Padding &#x27;
E   +  &quot;with &#x27;unknown&#x27;.&quot;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_specified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [1...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_unspecified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [2...
================== 2 failed, 14 passed, 2 deselected in 1.88s ==================</pre>
