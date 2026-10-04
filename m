From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ray: 2.58.0 -> 2.59.0
Date: Sun, 04 Oct 2026 14:11:33 +0000
Message-ID: <569708.c5980896487@nixpkgs.nixlore.dev>
In-Reply-To: <569708@nixpkgs.nixlore.dev>
References: <569708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569708#issuecomment-5980896487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569708`
Commit: `47608715b89702c223def04d0bd1582a9d317ea2`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.torchrl

  ✅ 12 packages built:

- python313Packages.ray
- python313Packages.docling-jobkit
- python313Packages.vllm
- python313Packages.docling-serve
- python314Packages.ray
- docling-serve
- python313Packages.kserve
- python314Packages.docling-jobkit
- vllm
- python314Packages.daft
- python314Packages.docling-serve
- python313Packages.daft

---
### `aarch64-linux`

  ✅ 9 packages built:

- python313Packages.ray
- python314Packages.ray
- python314Packages.daft
- docling-serve
- python313Packages.docling-serve
- python313Packages.docling-jobkit
- python314Packages.docling-jobkit
- python313Packages.daft
- python314Packages.docling-serve

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  ✅ 4 packages built:

- python313Packages.ray
- python313Packages.docling-jobkit
- python314Packages.ray
- python314Packages.docling-jobkit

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
ERROR test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_flow - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_collector - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_distributed.py::TestRayTrajsPerBatch::test_ray_trajs_per_batch_replay_buffer_rejects_regular_rb - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_collectors.py::TestCollectorStats::test_ray_collector_stats - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
= 3 failed, 24670 passed, 3401 skipped, 70 xfailed, 43513 warnings, 39 errors, 127 rerun in 990.15s (0:16:30) =</pre>
