From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.37 -> 0.3.38
Date: Thu, 03 Dec 2026 02:27:22 +0000
Message-ID: <596426.c7365479891@nixpkgs.nixlore.dev>
In-Reply-To: <596426@nixpkgs.nixlore.dev>
References: <596426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596426#issuecomment-7365479891
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596426`
Commit: `f703b80aafcd8a228270be99e0006dffe8cb3d59`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.torchrl

  ✅ 8 packages built:

- python313Packages.llama-cpp-python
- python313Packages.llm-gguf
- python313Packages.outlines
- python313Packages.kserve
- python313Packages.vllm
- python314Packages.llama-cpp-python
- python314Packages.llm-gguf
- vllm

---
### `aarch64-linux`

  ✅ 5 packages built:

- python313Packages.llama-cpp-python
- python313Packages.llm-gguf
- python314Packages.llama-cpp-python
- python314Packages.llm-gguf
- python313Packages.outlines

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python313Packages.llama-cpp-python
- python313Packages.llm-gguf
- python314Packages.llama-cpp-python
- python314Packages.llm-gguf
- python313Packages.outlines

---

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TimeMaxPoolConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TokenizerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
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
FAILED test/rb/test_rb_core.py::TestReplayBufferExport::test_shared_buffer_blocks_producer_process - assert False
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
= 6 failed, 25565 passed, 3511 skipped, 69 xfailed, 44403 warnings, 22 rerun in 1420.52s (0:23:40) =</pre>
