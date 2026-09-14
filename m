From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lancedb: 0.37.1 -> 0.38.0
Date: Mon, 14 Sep 2026 16:49:50 +0000
Message-ID: <560070.c5667516233@nixpkgs.nixlore.dev>
In-Reply-To: <560070@nixpkgs.nixlore.dev>
References: <560070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560070#issuecomment-5667516233
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560070`
Commit: `0a55a68b9ee7613647723f5b09120833731c8e93`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- crewai
- python313Packages.crewai
- python313Packages.lancedb
- python314Packages.crewai
- python314Packages.lancedb

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- crewai
- python313Packages.crewai
- python313Packages.lancedb
- python314Packages.crewai
- python314Packages.lancedb

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.lancedb
- python314Packages.lancedb

---

python313Packages.lancedb
<pre>   Compiling datafusion-functions-nested v54.1.0
   Compiling datafusion-sql v54.1.0
   Compiling datafusion-session v54.1.0
   Compiling datafusion-datasource v54.1.0
   Compiling datafusion-catalog v54.1.0
   Compiling lance-core v11.0.0
   Compiling lance-namespace v11.0.0
   Compiling datafusion-pruning v54.1.0
   Compiling datafusion-physical-optimizer v54.1.0
   Compiling lance-io v11.0.0
   Compiling datafusion-datasource-arrow v54.1.0
   Compiling datafusion-datasource-csv v54.1.0
   Compiling datafusion-datasource-json v54.1.0
   Compiling lance-select v11.0.0
   Compiling datafusion-catalog-listing v54.1.0
   Compiling datafusion-functions-table v54.1.0
   Compiling datafusion v54.1.0
   Compiling lance-index-core v11.0.0
   Compiling lance-namespace-impls v11.0.0
   Compiling lancedb v0.38.0 (/build/source/rust/lancedb)</pre>

python314Packages.lancedb
<pre>   Compiling datafusion-functions-nested v54.1.0
   Compiling datafusion-session v54.1.0
   Compiling datafusion-datasource v54.1.0
   Compiling datafusion-sql v54.1.0
   Compiling datafusion-catalog v54.1.0
   Compiling lance-core v11.0.0
   Compiling lance-namespace v11.0.0
   Compiling datafusion-pruning v54.1.0
   Compiling datafusion-physical-optimizer v54.1.0
   Compiling lance-io v11.0.0
   Compiling datafusion-datasource-arrow v54.1.0
   Compiling datafusion-datasource-csv v54.1.0
   Compiling datafusion-datasource-json v54.1.0
   Compiling lance-select v11.0.0
   Compiling datafusion-functions-table v54.1.0
   Compiling datafusion-catalog-listing v54.1.0
   Compiling datafusion v54.1.0
   Compiling lance-index-core v11.0.0
   Compiling lance-namespace-impls v11.0.0
   Compiling lancedb v0.38.0 (/build/source/rust/lancedb)</pre>

---

python313Packages.lancedb
<pre>   Compiling matchit v0.7.3
   Compiling async_cell v0.2.3
   Compiling axum v0.7.9
   Compiling radix_trie v0.2.1
   Compiling quanta v0.12.6
   Compiling tower-http v0.5.2
   Compiling snafu-derive v0.8.9
   Compiling ordered-float v4.6.0
   Compiling quick-xml v0.40.1
   Compiling sketches-ddsketch v0.3.1
   Compiling metrics-util v0.19.1
   Compiling snafu v0.8.9
   Compiling lance-datagen v11.0.0
   Compiling lancedb-python v0.38.0 (/build/source/python)
   Compiling env_filter v2.0.0
   Compiling pyo3-async-runtimes-macros v0.28.0
   Compiling pyo3-async-runtimes v0.28.0
   Compiling env_logger v0.11.11
   Compiling lance-namespace-impls v11.0.0
   Compiling lancedb v0.38.0 (/build/source/rust/lancedb)</pre>

python314Packages.lancedb
<pre>   Compiling datafusion-functions-nested v54.1.0
   Compiling datafusion-sql v54.1.0
   Compiling datafusion-session v54.1.0
   Compiling datafusion-datasource v54.1.0
   Compiling lance-core v11.0.0
   Compiling datafusion-catalog v54.1.0
   Compiling lance-namespace v11.0.0
   Compiling datafusion-pruning v54.1.0
   Compiling datafusion-physical-optimizer v54.1.0
   Compiling lance-io v11.0.0
   Compiling datafusion-datasource-json v54.1.0
   Compiling datafusion-datasource-arrow v54.1.0
   Compiling datafusion-datasource-csv v54.1.0
   Compiling lance-select v11.0.0
   Compiling datafusion-catalog-listing v54.1.0
   Compiling datafusion-functions-table v54.1.0
   Compiling datafusion v54.1.0
   Compiling lance-index-core v11.0.0
   Compiling lance-namespace-impls v11.0.0
   Compiling lancedb v0.38.0 (/build/source/rust/lancedb)</pre>

---

python313Packages.lancedb
<pre>
python/tests/test_table.py::test_sync_optimize_in_async
  /nix/var/nix/builds/nix-57787-698900631/source/python/python/tests/test_table.py:3838: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /nix/var/nix/builds/nix-57787-698900631/source/python/python/tests/test_table.py:3909: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/3n0yq6vad22jmcpyzd3w6c5xkfkrkhgy-python3.13-lancedb-0.38.0/lib/python3.13/site-packages/lancedb/table.py:4430: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_first_class_function_slice2.py::test_remote_registration_job_and_exact_version_reopen_round_trip - PermissionError: [Errno 1] Operation not permitted
FAILED test_first_class_function_slice2.py::test_blocking_remote_registration_returns_function_version - PermissionError: [Errno 1] Operation not permitted
FAILED test_permutation.py::test_permutation_is_stable_when_remote_scan_order_varies - PermissionError: [Errno 1] Operation not permitted
FAILED test_permutation.py::test_permutation_over_remote_table - PermissionError: [Errno 1] Operation not permitted
=== 4 failed, 977 passed, 28 skipped, 129 deselected, 177 warnings in 34.50s ===</pre>

python314Packages.lancedb
<pre>
python/tests/test_table.py::test_sync_optimize_in_async
  /nix/var/nix/builds/nix-62243-670813884/source/python/python/tests/test_table.py:3838: DeprecatedWarning: create_scalar_index is deprecated as of 0.25.0. Use create_index() with config=BTree()/Bitmap()/LabelList() instead.
    table.create_scalar_index(&quot;price&quot;, index_type=&quot;BTREE&quot;)

python/tests/test_table.py::test_replace_field_metadata
  /nix/var/nix/builds/nix-62243-670813884/source/python/python/tests/test_table.py:3909: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    table.replace_field_metadata(&quot;x&quot;, {&quot;foo&quot;: &quot;bar&quot;})

python/tests/test_table.py::test_replace_field_metadata
  /nix/store/28xy8azkpkiffvdiqbjb1m0wbkrbmsw1-python3.14-lancedb-0.38.0/lib/python3.14/site-packages/lancedb/table.py:4430: DeprecatedWarning: replace_field_metadata is deprecated as of 0.33.1. Use update_field_metadata() instead.
    LOOP.run(self._table.replace_field_metadata(field_name, new_metadata))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_first_class_function_slice2.py::test_remote_registration_job_and_exact_version_reopen_round_trip - PermissionError: [Errno 1] Operation not permitted
FAILED test_first_class_function_slice2.py::test_blocking_remote_registration_returns_function_version - PermissionError: [Errno 1] Operation not permitted
FAILED test_permutation.py::test_permutation_is_stable_when_remote_scan_order_varies - PermissionError: [Errno 1] Operation not permitted
FAILED test_permutation.py::test_permutation_over_remote_table - PermissionError: [Errno 1] Operation not permitted
=== 4 failed, 976 passed, 28 skipped, 130 deselected, 177 warnings in 33.11s ===</pre>
