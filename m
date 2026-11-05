From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datafusion: 54.0.0 -> 55.0.0
Date: Thu, 05 Nov 2026 03:19:15 +0000
Message-ID: <574044.c6648750758@nixpkgs.nixlore.dev>
In-Reply-To: <574044@nixpkgs.nixlore.dev>
References: <574044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574044#issuecomment-6648750758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574044`
Commit: `b4130e6214dd5299d502aeb3bf41c188d948ec06`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- adscan

  ❌ 11 packages failed to build:

- crewai
- python313Packages.lancedb
- python313Packages.crewai
- python313Packages.daft
- python313Packages.pylance
- python313Packages.rerun-sdk
- python314Packages.lancedb
- python314Packages.crewai
- python314Packages.pylance
- python314Packages.rerun-sdk
- python314Packages.daft

  ✅ 41 packages built:

- apache-airflow
- contact
- aclpubcheck
- exegol
- markitdown
- meshtastic
- pandera
- markitdown-mcp
- alpaca
- python313Packages.datafusion
- convertx
- python313Packages.clu
- python313Packages.mlcroissant
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.dm-sonnet
- python313Packages.pyiceberg
- python313Packages.pandera
- python313Packages.storage3
- python313Packages.pdfplumber
- python313Packages.layoutparser
- python313Packages.supabase
- python313Packages.pandantic
- python313Packages.tensorflow-datasets
- python314Packages.datafusion
- python314Packages.markitdown
- python314Packages.meshtastic
- python313Packages.markitdown
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python313Packages.unstructured-inference
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.mlcroissant
- python314Packages.pandantic
- tocpdf
- python314Packages.unstructured-inference
- python314Packages.layoutparser
- unstructured-api

---

Error logs: `x86_64-linux`

python313Packages.daft
<pre>  ]
  Total non-selected idle workers: 2
  Total non-selected idle workers USS bytes: 0.08GB
  To see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`
  Top 10 memory users: PID      MEM(GB) COMMAND
  23213 0.48    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23207 0.47    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23216 0.45    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23223 0.39    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23198 0.37    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -m pytest --ignore-glob=t...
  23204 0.21    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23201 0.19    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23220 0.17    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  23210 0.16    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -u -c import sys;exec(eva...
  91409 0.12    /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 -c
  Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-observability/user-guides/debug-apps/debug-memory.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero. Since 2.56, Ray updated the oom killing policy to enabling killing multiple workers and selecting workers based on the time since the task start executing. To revert to the legacy policy of determining worker to oom kill based on owner group size or only selecting a single worker to kill at a time, set the environment variable `RAY_worker_killing_policy_by_group` to true before starting Ray. If the idle workers have a non-trivial memory footprint at the time of OOM (check OOM log for non-selected idle workers), consider setting the environment variable `RAY_idle_worker_killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.

assert 1 == 0
 +  where 1 = CompletedProcess(args=[&#x27;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13&#x27;, &#x27;-c&#x27;, &#x27;\nimport r..._killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.\n&#x27;).returncode
=== 2 failed, 58962 passed, 2620 skipped, 5278 warnings in 576.14s (0:09:36) ===</pre>

python313Packages.pylance
<pre>python/tests/test_fork.py::test_table_roundtrip
  /nix/store/9244glhmx931smsjrv8xrzxbgyz3y0m5-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/__init__.py:358: UserWarning: lance is not fork-safe. If you are using multiprocessing, use spawn or forkserver instead.
    warnings.warn(

python/tests/torch_tests/test_data.py::test_sample_fragments
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
  /nix/store/9244glhmx931smsjrv8xrzxbgyz3y0m5-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/9244glhmx931smsjrv8xrzxbgyz3y0m5-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

python/tests/torch_tests/test_bench_utils.py::test_ground_truth
python/tests/test_vector_index.py::test_torch_index_with_nans[Legacy]
python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
python/tests/test_vector_index.py::test_index_cast_centroids
  /nix/store/9244glhmx931smsjrv8xrzxbgyz3y0m5-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    return torch.from_numpy(nparr)
</pre>

python313Packages.rerun-sdk
<pre>=============================== warnings summary ===============================
rerun_py/tests/unit/test_multiprocessing_gc.py::test_multiprocessing_gc
  /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=11913) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots passed. 3 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_empty_contents_empty_result - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_include_tombstones_surfaces_clear_column - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_include_semantically_empty_surfaces_null_column - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_data_equality - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_chunk_store_path - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_sweep_order_observable - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_own_chunk_default - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_gop_batching - ImportError: Incompatible DataFusion table provider major version 54; expec...
===== 8 failed, 1273 passed, 7 skipped, 37 deselected, 1 warning in 27.56s =====</pre>

python314Packages.pylance
<pre>
python/tests/test_vector_index.py::test_torch_index_all_nan_rejected
python/tests/test_vector_index.py::test_torch_index_nan_init_centroid
  /nix/store/nqlx23w2l4cy2js9hw4n1v95anxfq8cz-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    return torch.from_numpy(nparr)

python/tests/torch_tests/test_data.py::test_iter_filter
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
  /nix/store/nqlx23w2l4cy2js9hw4n1v95anxfq8cz-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/nqlx23w2l4cy2js9hw4n1v95anxfq8cz-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
===== 1 failed, 1794 passed, 405 skipped, 10 warnings in 66.56s (0:01:06) ======</pre>

python314Packages.rerun-sdk
<pre>        &quot;&quot;&quot;Creates a :py:class:`~datafusion.dataframe.DataFrame` from a table.&quot;&quot;&quot;
&gt;       return DataFrame(self.ctx.read_table(table))
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^
E       ImportError: Incompatible DataFusion table provider major version 54; expected 55. Rebuild the library providing this object against a matching DataFusion.

/nix/store/n72hz9angfzzpd79ghyijfy3n7966qh0-python3.14-datafusion-55.0.0/lib/python3.14/site-packages/datafusion/context.py:2413: ImportError
--------------------------- snapshot report summary ----------------------------
3 snapshots passed. 3 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_empty_contents_empty_result - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_include_tombstones_surfaces_clear_column - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_chunk_store_reader.py::test_include_semantically_empty_surfaces_null_column - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_data_equality - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_chunk_store_path - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_sweep_order_observable - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_own_chunk_default - ImportError: Incompatible DataFusion table provider major version 54; expec...
FAILED rerun_py/tests/integration/test_optimized_stream.py::test_gop_batching - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 8 failed, 1273 passed, 7 skipped, 37 deselected in 26.99s ===========</pre>

python314Packages.daft
<pre>  ]
  Total non-selected idle workers: 2
  Total non-selected idle workers USS bytes: 0.09GB
  To see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`
  Top 10 memory users: PID      MEM(GB) COMMAND
  23217 0.48    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  23198 0.32    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -m pytest --ignore-glob=te...
  23207 0.32    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  23204 0.29    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  23213 0.17    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  23220 0.14    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  83440 0.14    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -c
  23201 0.13    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  23210 0.13    /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 -u -c import sys;exec(eval...
  87626 0.13    ray::RemoteFlotillaRunner.run_plan
  Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-observability/user-guides/debug-apps/debug-memory.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero. Since 2.56, Ray updated the oom killing policy to enabling killing multiple workers and selecting workers based on the time since the task start executing. To revert to the legacy policy of determining worker to oom kill based on owner group size or only selecting a single worker to kill at a time, set the environment variable `RAY_worker_killing_policy_by_group` to true before starting Ray. If the idle workers have a non-trivial memory footprint at the time of OOM (check OOM log for non-selected idle workers), consider setting the environment variable `RAY_idle_worker_killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.

assert 1 == 0
 +  where 1 = CompletedProcess(args=[&#x27;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14&#x27;, &#x27;-c&#x27;, &#x27;\nimport ra..._killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.\n&#x27;).returncode
=== 2 failed, 58962 passed, 2620 skipped, 5278 warnings in 595.79s (0:09:55) ===</pre>
