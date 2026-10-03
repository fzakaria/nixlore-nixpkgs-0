From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ray: 2.58.0 -> 2.59.0
Date: Sat, 03 Oct 2026 13:42:21 +0000
Message-ID: <569708.c5969735031@nixpkgs.nixlore.dev>
In-Reply-To: <569708@nixpkgs.nixlore.dev>
References: <569708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569708#issuecomment-5969735031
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

- python314Packages.ray
- python313Packages.ray
- python313Packages.vllm
- docling-serve
- vllm
- python314Packages.docling-jobkit
- python313Packages.docling-jobkit
- python314Packages.daft
- python314Packages.docling-serve
- python313Packages.docling-serve
- python313Packages.kserve
- python313Packages.daft

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- python314Packages.docling-jobkit
- docling-serve
- python314Packages.docling-serve
- python313Packages.docling-serve
- python313Packages.docling-jobkit

  ✅ 4 packages built:

- python314Packages.ray
- python313Packages.ray
- python314Packages.daft
- python313Packages.daft

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.daft
- python313Packages.daft

  ✅ 4 packages built:

- python314Packages.ray
- python313Packages.ray
- python314Packages.docling-jobkit
- python313Packages.docling-jobkit

---

python313Packages.torchrl
<pre>ERROR test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_collector - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_csv_logger_returns_ray_logger - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
ERROR test/test_loggers.py::TestRayLogger::test_csv_logger_returns_csv_logger - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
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
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/test_collectors.py::TestCollectorStats::test_ray_collector_stats - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - PermissionError: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
= 3 failed, 24670 passed, 3401 skipped, 70 xfailed, 43518 warnings, 39 errors, 126 rerun in 590.91s (0:09:50) =</pre>
