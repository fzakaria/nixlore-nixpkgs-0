From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ijson: 3.5.1 -> 3.6.0
Date: Thu, 15 Oct 2026 00:27:09 +0000
Message-ID: <574128.c6181513804@nixpkgs.nixlore.dev>
In-Reply-To: <574128@nixpkgs.nixlore.dev>
References: <574128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574128#issuecomment-6181513804
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574128`
Commit: `33f7a4ea720197cdd2e55261e255065f059c0155`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.daft
- python313Packages.torchrl
- python314Packages.txtai

  ✅ 73 packages built:

- codecov-cli
- getsploit
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- aider-chat-with-help
- pandera
- aider-chat-full
- alpaca
- phonemizer
- open-webui
- python313Packages.azure-kusto-data
- python313Packages.azure-kusto-ingest
- paperless-ngx
- python313Packages.flowlogs-reader
- python313Packages.ijson
- python313Packages.csvw
- python313Packages.frictionless
- python313Packages.daft
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llm-gemini
- python313Packages.llm-sentence-transformers
- python313Packages.misaki
- python313Packages.manifest-ml
- python313Packages.kserve
- python313Packages.parquet
- python313Packages.phonemizer
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.pysnow
- python313Packages.thriftpy2
- python313Packages.pandera
- python313Packages.svgdigitizer
- python313Packages.msticpy
- python313Packages.vllm
- python313Packages.vulners
- python314Packages.azure-kusto-data
- python313Packages.vllm-tt-plugin
- python314Packages.csvw
- python314Packages.azure-kusto-ingest
- python314Packages.flowlogs-reader
- python314Packages.frictionless
- python314Packages.ijson
- python314Packages.kokoro
- python313Packages.txtai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.langchain-huggingface
- python314Packages.llm-gemini
- python314Packages.llm-sentence-transformers
- python314Packages.misaki
- python314Packages.manifest-ml
- python314Packages.parquet
- python314Packages.phonemizer
- python314Packages.pysnow
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.thriftpy2
- python314Packages.pandera
- python314Packages.vulners
- python314Packages.msticpy
- skypilot
- vllm
- vunnel
- tests.home-assistant-components.azure_data_explorer
- vectorcode
- vimPlugins.vectorcode-nvim

---

python314Packages.daft
<pre>  ]
  Total non-selected idle workers: 2
  Total non-selected idle workers USS bytes: 0.09GB
  To see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`
  Top 10 memory users: PID      MEM(GB) COMMAND
  23986 0.52    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23983 0.51    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23998 0.50    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  24004 0.49    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23995 0.49    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  24001 0.47    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23992 0.47    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  94100 0.16    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 -c
  94155 0.07    /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 /nix/store/akpxdwgq5vjy53k...
  94234 0.06    ray::DashboardAgent
  Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-observability/user-guides/debug-apps/debug-memory.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero. Since 2.56, Ray updated the oom killing policy to enabling killing multiple workers and selecting workers based on the time since the task start executing. To revert to the legacy policy of determining worker to oom kill based on owner group size or only selecting a single worker to kill at a time, set the environment variable `RAY_worker_killing_policy_by_group` to true before starting Ray. If the idle workers have a non-trivial memory footprint at the time of OOM (check OOM log for non-selected idle workers), consider setting the environment variable `RAY_idle_worker_killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.

assert 1 == 0
 +  where 1 = CompletedProcess(args=[&#x27;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14&#x27;, &#x27;-c&#x27;, &#x27;\nimport ra..._killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.\n&#x27;).returncode
=== 2 failed, 58962 passed, 2620 skipped, 5278 warnings in 750.19s (0:12:30) ===</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StorageConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictModuleConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictPrimerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TimeMaxPoolConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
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
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
= 3 failed, 24852 passed, 3406 skipped, 69 xfailed, 43382 warnings, 21 rerun in 2494.50s (0:41:34) =</pre>
