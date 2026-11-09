From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datafusion: 54.0.0 -> 55.0.0
Date: Mon, 09 Nov 2026 10:18:33 +0000
Message-ID: <574044.c6737571631@nixpkgs.nixlore.dev>
In-Reply-To: <574044@nixpkgs.nixlore.dev>
References: <574044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574044#issuecomment-6737571631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574044`
Commit: `e20f67a7460bcfc36f0e4e8c6c37e1d85b0912f0`

---
### `x86_64-linux`

  ❌ 24 packages failed to build:

- adscan
- convertx
- markitdown
- python313Packages.pylance
- python313Packages.rerun-sdk
- python313Packages.tensorflow-datasets
- python314Packages.lancedb
- python314Packages.markitdown
- python314Packages.daft
- python314Packages.pylance
- python314Packages.rerun-sdk
- python314Packages.mlcroissant
- crewai
- markitdown-mcp
- hindsight-api-slim
- alpaca
- python313Packages.crewai
- python313Packages.lancedb
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.markitdown
- python313Packages.mlcroissant
- python314Packages.crewai
- python313Packages.daft

  ✅ 31 packages built:

- aclpubcheck
- apache-airflow
- python313Packages.pandantic
- python313Packages.layoutparser
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.unstructured-inference
- python314Packages.datafusion
- python314Packages.layoutparser
- python314Packages.meshtastic
- cgt-calc
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- tocpdf
- python314Packages.pandera
- python314Packages.unstructured-inference
- exegol
- python313Packages.datafusion
- unstructured-api
- pandera
- meshtastic
- python313Packages.pyiceberg
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- contact
- python313Packages.pandera
- python313Packages.meshtastic

---
### `aarch64-linux`

  ❌ 15 packages failed to build:

- crewai
- python313Packages.rerun-sdk
- python314Packages.lancedb
- python314Packages.pylance
- python314Packages.rerun-sdk
- python314Packages.crewai
- convertx
- python313Packages.mlcroissant
- python313Packages.pylance
- python314Packages.daft
- python313Packages.lancedb
- python313Packages.crewai
- python314Packages.mlcroissant
- python313Packages.daft
- markitdown-mcp

  ✅ 29 packages built:

- aclpubcheck
- python313Packages.datafusion
- python313Packages.supabase
- python314Packages.layoutparser
- apache-airflow
- python314Packages.meshtastic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- tocpdf
- alpaca
- python314Packages.datafusion
- exegol
- pandera
- cgt-calc
- python313Packages.pandantic
- python313Packages.pyiceberg
- python313Packages.meshtastic
- contact
- python313Packages.pdfplumber
- python313Packages.pandera
- python313Packages.layoutparser
- python313Packages.pandas-stubs
- python313Packages.storage3
- python314Packages.pandantic
- meshtastic

---
### `aarch64-darwin`

  ❌ 16 packages failed to build:

- python314Packages.lancedb
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.pylance
- python314Packages.rerun-sdk
- python313Packages.pylance
- markitdown-mcp
- python313Packages.lancedb
- python313Packages.rerun-sdk
- python314Packages.daft
- markitdown
- python313Packages.daft
- python313Packages.mlcroissant
- hindsight-api-slim
- unstructured-api
- python313Packages.markitdown

  ✅ 26 packages built:

- aclpubcheck
- python314Packages.datafusion
- python314Packages.layoutparser
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.unstructured-inference
- tocpdf
- exegol
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.pyiceberg
- apache-airflow
- pandera
- python313Packages.pdfplumber
- python313Packages.supabase
- python313Packages.unstructured-inference
- python313Packages.storage3
- python313Packages.pandera
- python313Packages.layoutparser
- cgt-calc
- python313Packages.datafusion

---

Error logs: `x86_64-linux`

python313Packages.pylance
<pre>python/tests/torch_tests/test_data.py::test_iter_over_dataset_bfloat16
python/tests/torch_tests/test_data.py::test_convert_int_tensors[int64]
python/tests/torch_tests/test_data.py::test_sample_fragments
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
  /nix/store/yy3fh3j3y2msykwlggrrirrqxwjmzlbm-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_torch_kmeans.py::test_torch_kmeans_nans
  /nix/store/yy3fh3j3y2msykwlggrrirrqxwjmzlbm-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/kmeans.py:98: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    data = torch.from_numpy(np_tensor)

python/tests/test_vector_index.py: 10 warnings
  /nix/store/7wzngapzxbb8bv0n2vxi2rxyyb08k9hr-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/data/dataloader.py:759: UserWarning: &#x27;pin_memory&#x27; argument is set as true but no accelerator is found, then device pinned memory won&#x27;t be used.
    super().__init__(loader)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 1 failed, 1808 passed, 2200 skipped, 32 warnings in 32.10s ==========</pre>

python313Packages.rerun-sdk
<pre>rerun_py/tests/unit/test_multiprocessing_gc.py::test_multiprocessing_gc
  /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=10496) is multi-threaded, use of fork() may lead to deadlocks in the child.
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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
==== 9 failed, 1372 passed, 7 skipped, 38 deselected, 11 warnings in 10.90s ====</pre>

python314Packages.pylance
<pre>python/tests/torch_tests/test_data.py::test_convert_int_tensors[int64]
python/tests/torch_tests/test_data.py::test_sample_batches
python/tests/torch_tests/test_data.py::test_blob_api
python/tests/torch_tests/test_data.py::test_iter_over_dataset_bfloat16
python/tests/torch_tests/test_data.py::test_sample_fragments
python/tests/torch_tests/test_data.py::test_convert_int_tensors[uint8]
python/tests/torch_tests/test_data.py::test_sample_batches_with_filter
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
  /nix/store/ylr6hiq74gmgmb61rh1768119ab3da1k-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/ylr6hiq74gmgmb61rh1768119ab3da1k-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 1 failed, 1794 passed, 2197 skipped, 17 warnings in 21.48s ==========</pre>

python314Packages.rerun-sdk
<pre>rerun_py/tests/unit/test_dataloader_query_indices.py::test_manifest_decode_anchors_are_preserved_with_an_aligned_layout[RerunMapDataset]
  /build/source/rerun_py/tests/unit/test_dataloader_query_indices.py:667: RuntimeWarning: The default multiprocessing start method is &#x27;fork&#x27;. The Rerun dataloader needs &#x27;spawn&#x27; or &#x27;forkserver&#x27; for DataLoader workers (num_workers &gt; 0). Forked workers will deadlock on their first catalog call. Pass `multiprocessing_context=multiprocessing.get_context(&#x27;spawn&#x27;)` to your DataLoader, or call `torch.multiprocessing.set_start_method(&#x27;spawn&#x27;)` before creating workers. You can ignore this warning if you use num_workers=0.
    RerunMapDataset.from_manifest(manifest, source, fields, timeline_sampling=timeline_sampling)[0]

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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
==== 9 failed, 1372 passed, 7 skipped, 38 deselected, 10 warnings in 11.51s ====</pre>

---

Error logs: `aarch64-linux`

python313Packages.rerun-sdk
<pre>rerun_py/tests/unit/test_multiprocessing_gc.py::test_multiprocessing_gc
  /nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=10391) is multi-threaded, use of fork() may lead to deadlocks in the child.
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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
==== 9 failed, 1372 passed, 7 skipped, 38 deselected, 11 warnings in 10.33s ====</pre>

python314Packages.pylance
<pre>  /nix/store/bhdn8xgncnrpczmfzfqp7jyvp3acs7jd-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    return torch.from_numpy(nparr)

python/tests/torch_tests/test_data.py::test_iter_filter
python/tests/torch_tests/test_data.py::test_sample_batches
python/tests/torch_tests/test_data.py::test_blob_api
python/tests/torch_tests/test_data.py::test_sample_batches_with_filter
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
  /nix/store/bhdn8xgncnrpczmfzfqp7jyvp3acs7jd-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/bhdn8xgncnrpczmfzfqp7jyvp3acs7jd-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 1 failed, 1792 passed, 533 skipped, 12 warnings in 36.77s ===========</pre>

python314Packages.rerun-sdk
<pre>rerun_py/tests/unit/test_dataloader_query_indices.py::test_manifest_decode_anchors_are_preserved_with_an_aligned_layout[RerunMapDataset]
  /build/source/rerun_py/tests/unit/test_dataloader_query_indices.py:667: RuntimeWarning: The default multiprocessing start method is &#x27;fork&#x27;. The Rerun dataloader needs &#x27;spawn&#x27; or &#x27;forkserver&#x27; for DataLoader workers (num_workers &gt; 0). Forked workers will deadlock on their first catalog call. Pass `multiprocessing_context=multiprocessing.get_context(&#x27;spawn&#x27;)` to your DataLoader, or call `torch.multiprocessing.set_start_method(&#x27;spawn&#x27;)` before creating workers. You can ignore this warning if you use num_workers=0.
    RerunMapDataset.from_manifest(manifest, source, fields, timeline_sampling=timeline_sampling)[0]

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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
==== 9 failed, 1372 passed, 7 skipped, 38 deselected, 10 warnings in 26.72s ====</pre>

python313Packages.pylance
<pre>python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
  /nix/store/qpr2d0dzihigfin5icb7jy9gnzkpkrhd-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

python/tests/torch_tests/test_torch_kmeans.py::test_torch_kmeans_nans
  /nix/store/qpr2d0dzihigfin5icb7jy9gnzkpkrhd-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/kmeans.py:98: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:213.)
    data = torch.from_numpy(np_tensor)

python/tests/test_vector_index.py::test_index_with_no_centroid_movement
python/tests/test_vector_index.py::test_index_with_no_centroid_movement
python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
python/tests/test_vector_index.py::test_torch_index_with_nans[Legacy]
  /nix/store/8qj1iavlh1lmkzc54m0y9w6drlisdr06-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/data/dataloader.py:759: UserWarning: &#x27;pin_memory&#x27; argument is set as true but no accelerator is found, then device pinned memory won&#x27;t be used.
    super().__init__(loader)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 1 failed, 1805 passed, 2712 skipped, 20 warnings in 41.68s ==========</pre>

---

Error logs: `aarch64-darwin`

python314Packages.pylance
<pre>    warnings.warn(

python/tests/test_vector_index.py::test_torch_index_nan_init_centroid
  /nix/store/iid3rav576zxazx2cvklzlgiq4j25gcs-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /nix/var/nix/builds/nix-98614-3339318614/pytorch/torch/csrc/utils/tensor_numpy.cpp:219.)
    return torch.from_numpy(nparr)

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/iid3rav576zxazx2cvklzlgiq4j25gcs-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

python/tests/torch_tests/test_data.py::test_sample_batches
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists
python/tests/torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor
  /nix/store/iid3rav576zxazx2cvklzlgiq4j25gcs-python3.14-pylance-14.0.2/lib/python3.14/site-packages/lance/torch/data.py:166: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /nix/var/nix/builds/nix-98614-3339318614/pytorch/torch/csrc/utils/tensor_numpy.cpp:219.)
    tensor = torch.from_numpy(arr.to_numpy(zero_copy_only=False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
=========== 1 failed, 1793 passed, 533 skipped, 9 warnings in 30.11s ===========</pre>

python314Packages.rerun-sdk
<pre>                optional_dep=&quot;catalog&quot;,
            )
E           rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; version 55.0.0 is incompatible with rerun. Please install rerun as rerun-sdk[catalog]/rerun-sdk[all] to use this functionality. Compatible major version(s): 54

/nix/store/8r34yyx9mxvvv9pvhgv1wcva0yr977aa-python3.14-rerun-sdk-0.42.0/lib/python3.14/site-packages/rerun/catalog/_catalog_client.py:172: RerunIncompatibleDependencyVersionError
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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
========== 9 failed, 1370 passed, 9 skipped, 38 deselected in 21.24s ===========</pre>

python313Packages.pylance
<pre>python/tests/test_vector_index.py::test_index_cast_centroids
  /nix/store/s72zv52wcss67aw5gfs1p6i2j0y7pgl1-python3.13-pylance-14.0.2/lib/python3.13/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /nix/var/nix/builds/nix-20327-1164131606/pytorch/torch/csrc/utils/tensor_numpy.cpp:219.)
    return torch.from_numpy(nparr)

python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
python/tests/test_vector_index.py::test_torch_index_with_nans[Legacy]
python/tests/test_vector_index.py::test_index_with_no_centroid_movement
python/tests/test_vector_index.py::test_index_with_no_centroid_movement
python/tests/test_vector_index.py::test_index_cast_centroids
python/tests/test_vector_index.py::test_index_cast_centroids
python/tests/test_vector_index.py::test_index_cast_centroids
python/tests/test_vector_index.py::test_index_cast_centroids
  /nix/store/wgqyyqs8nbyd3896wwk1y1dcycjh05s9-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/data/dataloader.py:759: UserWarning: &#x27;pin_memory&#x27; argument is set as true but no accelerator is found, then device pinned memory won&#x27;t be used.
    super().__init__(loader)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_table_provider.py::test_custom_udf_filter - ImportError: Incompatible DataFusion table provider major version 54; expec...
========== 1 failed, 1807 passed, 536 skipped, 18 warnings in 41.13s ===========</pre>

python313Packages.rerun-sdk
<pre>                optional_dep=&quot;catalog&quot;,
            )
E           rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; version 55.0.0 is incompatible with rerun. Please install rerun as rerun-sdk[catalog]/rerun-sdk[all] to use this functionality. Compatible major version(s): 54

/nix/store/q2c9sp4ykpw8i8v7vs00x6clfk81fq3k-python3.13-rerun-sdk-0.42.0/lib/python3.13/site-packages/rerun/catalog/_catalog_client.py:172: RerunIncompatibleDependencyVersionError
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
FAILED rerun_py/tests/unit/test_catalog_client_url.py::test_catalog_client_rejects_unknown_scheme - rerun.error_utils.RerunIncompatibleDependencyVersionError: &#x27;datafusion&#x27; ver...
========== 9 failed, 1370 passed, 9 skipped, 38 deselected in 11.37s ===========</pre>
