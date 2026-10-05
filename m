From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.24.0 -> 0.26.0
Date: Mon, 05 Oct 2026 19:36:00 +0000
Message-ID: <570513.c6001648072@nixpkgs.nixlore.dev>
In-Reply-To: <570513@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513#issuecomment-6001648072
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570513`
Commit: `6e251ab2e4858139e08e5aa452d818237ff22abf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 3 packages built:

- python313Packages.kserve
- python313Packages.vllm
- vllm

---

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[LazyStackStorageConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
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
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/test_collectors.py::TestCollectorStats::test_ray_collector_stats - AttributeError: module &#x27;ray.internal&#x27; has no attribute &#x27;free&#x27;
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
= 6 failed, 24705 passed, 3402 skipped, 70 xfailed, 43541 warnings, 21 rerun in 1596.29s (0:26:36) =</pre>
