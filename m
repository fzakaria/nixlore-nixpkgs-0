From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gymnasium: 1.3.0 -> 1.4.0
Date: Mon, 05 Oct 2026 12:42:56 +0000
Message-ID: <570474.c5994675727@nixpkgs.nixlore.dev>
In-Reply-To: <570474@nixpkgs.nixlore.dev>
References: <570474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570474#issuecomment-5994675727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570474`
Commit: `b834609c4f519800d335cdda504a4b033699d28d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.torchrl

  ✅ 21 packages built:

- python313Packages.gymnasium
- python313Packages.ale-py
- python313Packages.stable-baselines3
- python313Packages.lerobot
- python313Packages.pettingzoo
- python313Packages.minari
- python313Packages.tianshou
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.vmas
- python314Packages.gymnasium
- python314Packages.minari
- python314Packages.lerobot
- minari
- python314Packages.ale-py
- python314Packages.stable-baselines3
- python314Packages.pettingzoo
- python314Packages.tianshou
- python314Packages.shimmy
- python314Packages.skrl
- python314Packages.vmas

---
### `aarch64-linux`

  ✅ 21 packages built:

- minari
- python313Packages.gymnasium
- python313Packages.ale-py
- python313Packages.stable-baselines3
- python313Packages.minari
- python313Packages.lerobot
- python313Packages.pettingzoo
- python313Packages.tianshou
- python314Packages.ale-py
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.pettingzoo
- python314Packages.stable-baselines3
- python314Packages.minari
- python314Packages.tianshou
- python313Packages.shimmy
- python314Packages.skrl
- python314Packages.shimmy
- python313Packages.skrl
- python313Packages.vmas
- python314Packages.vmas

---
### `aarch64-darwin`

  ✅ 15 packages built:

- python313Packages.gymnasium
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.lerobot
- python314Packages.gymnasium
- minari
- python314Packages.minari
- python314Packages.ale-py
- python313Packages.tianshou
- python313Packages.ale-py
- python314Packages.lerobot
- python314Packages.stable-baselines3
- python314Packages.pettingzoo
- python314Packages.tianshou
- python313Packages.stable-baselines3

---

python313Packages.torchrl
<pre>ERROR test/test_loggers.py::TestRayLogger::test_csv_logger_returns_csv_logger - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_log_scalar - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_errors_are_synchronous - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_log_metrics - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_log_metrics_with_tensors - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_log_hparams - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_repr - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_non_logging_method_is_not_exposed - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_private_attr_raises - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_ray_actor_options - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_exp_name_property - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_log_dir_property - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_get_logger_with_ray - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_distributed.py::TestRayTrajsPerBatch::test_ray_trajs_per_batch_replay_buffer_rejects_regular_rb - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_collectors.py::TestCollectorStats::test_ray_collector_stats - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[True] - AssertionError: Leaked python processes detected after collector.shutdown().
= 5 failed, 24668 passed, 3401 skipped, 70 xfailed, 43488 warnings, 39 errors, 136 rerun in 1535.85s (0:25:35) =</pre>
