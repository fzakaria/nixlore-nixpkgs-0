From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyiceberg: 0.11.1 -> 0.12.0
Date: Wed, 16 Sep 2026 14:07:07 +0000
Message-ID: <560480.c5698827413@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480#issuecomment-5698827413
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560480`
Commit: `e8518720a27d9c5a09a25b51bd2656c4a749bdba`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  ✅ 46 packages built:

- exegol
- python313Packages.geoarrow-pyarrow
- markitdown-mcp
- pandera
- markitdown
- adscan
- python313Packages.pyiceberg-core
- python313Packages.storage3
- python313Packages.pyiceberg
- python313Packages.supabase
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python314Packages.geoarrow-pyarrow
- python313Packages.layoutparser
- python313Packages.mlcroissant
- python314Packages.layoutparser
- python313Packages.unstructured-inference
- python313Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.mlcroissant
- meshtastic
- python314Packages.markitdown
- python314Packages.pandera
- python314Packages.meshtastic
- python314Packages.unstructured-inference
- contact
- python314Packages.pandantic
- tocpdf
- python313Packages.markitdown
- apache-airflow
- python313Packages.tensorflow-datasets
- python313Packages.dm-sonnet
- python313Packages.clu
- crewai
- alpaca
- python314Packages.crewai
- python313Packages.crewai
- unstructured-api
- python313Packages.meshtastic
- convertx

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- convertx

  ✅ 39 packages built:

- python313Packages.geoarrow-pyarrow
- exegol
- apache-airflow
- pandera
- python313Packages.pandas-stubs
- python313Packages.mlcroissant
- markitdown-mcp
- python313Packages.pandantic
- adscan
- python313Packages.layoutparser
- markitdown
- python313Packages.markitdown
- contact
- python313Packages.meshtastic
- crewai
- meshtastic
- alpaca
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.pyiceberg-core
- python314Packages.geoarrow-pyarrow
- python314Packages.meshtastic
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.markitdown
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- tocpdf
- python313Packages.pandera
- python314Packages.pandera
- python313Packages.crewai
- python314Packages.crewai
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.mlcroissant
- python314Packages.layoutparser
- python314Packages.pandantic

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- apache-airflow
- python313Packages.daft
- python314Packages.daft

  ✅ 32 packages built:

- python313Packages.geoarrow-pyarrow
- python313Packages.pyiceberg-core
- python313Packages.storage3
- python314Packages.geoarrow-pyarrow
- python313Packages.pyiceberg
- exegol
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python314Packages.layoutparser
- python313Packages.supabase
- python313Packages.layoutparser
- python314Packages.markitdown
- python314Packages.unstructured-inference
- pandera
- python314Packages.pandantic
- markitdown-mcp
- python314Packages.pandera
- markitdown
- python313Packages.pandantic
- tocpdf
- python313Packages.markitdown
- python313Packages.pandera
- python313Packages.unstructured-inference
- python314Packages.mlcroissant
- python313Packages.mlcroissant
- unstructured-api

---

python313Packages.daft
<pre>  /build/source/tests/udf/my_funcs.py:11: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/test_session.py::test_session_function_priority_over_catalog
tests/test_session.py::test_session_catalog_function_fallback
  /build/source/tests/udf/my_funcs.py:16: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
  /nix/store/wj1f56qky4pmjc7l0r6b6l7whnnw7hp6-python3-3.13.15/lib/python3.13/subprocess.py:1921: RuntimeWarning: os.fork() was called. os.fork() is incompatible with multithreaded code, and JAX is multithreaded, so this will likely lead to a deadlock.
    self.pid = _fork_exec(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_int_to_long - assert ╭───────╮\n│ id    │\n│ ---   │\n│ Int64 │\n╞═══════╡\n│ 42    │\n├╌╌╌╌╌╌╌┤\n│ 999   │\n╰───────╯\n is None
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_float_to_double - assert ╭───────────────────╮\n│ val               │\n│ ---               │\n│ Float64           │\n╞═══════════════════╡\n│ 1.5               │\n├╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤\n│ 9.899999618530273 │\n╰───────────────────╯\n is None
=== 2 failed, 58964 passed, 2620 skipped, 8528 warnings in 85.60s (0:01:25) ====</pre>

python314Packages.daft
<pre>  /build/source/tests/udf/my_funcs.py:11: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/test_session.py::test_session_function_priority_over_catalog
tests/test_session.py::test_session_catalog_function_fallback
  /build/source/tests/udf/my_funcs.py:16: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
  /nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/subprocess.py:1920: RuntimeWarning: os.fork() was called. os.fork() is incompatible with multithreaded code, and JAX is multithreaded, so this will likely lead to a deadlock.
    self.pid = _fork_exec(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_int_to_long - assert ╭───────╮\n│ id    │\n│ ---   │\n│ Int64 │\n╞═══════╡\n│ 42    │\n├╌╌╌╌╌╌╌┤\n│ 999   │\n╰───────╯\n is None
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_float_to_double - assert ╭───────────────────╮\n│ val               │\n│ ---               │\n│ Float64           │\n╞═══════════════════╡\n│ 1.5               │\n├╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤\n│ 9.899999618530273 │\n╰───────────────────╯\n is None
=== 2 failed, 58964 passed, 2620 skipped, 8528 warnings in 82.52s (0:01:22) ====</pre>

---

python313Packages.daft
<pre>  /build/source/tests/udf/my_funcs.py:11: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/test_session.py::test_session_function_priority_over_catalog
tests/test_session.py::test_session_catalog_function_fallback
  /build/source/tests/udf/my_funcs.py:16: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
  /nix/store/s81lcrdqrwmvnqdl8h7m711xafjdx17f-python3-3.13.15/lib/python3.13/subprocess.py:1921: RuntimeWarning: os.fork() was called. os.fork() is incompatible with multithreaded code, and JAX is multithreaded, so this will likely lead to a deadlock.
    self.pid = _fork_exec(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_int_to_long - assert ╭───────╮\n│ id    │\n│ ---   │\n│ Int64 │\n╞═══════╡\n│ 42    │\n├╌╌╌╌╌╌╌┤\n│ 999   │\n╰───────╯\n is None
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_float_to_double - assert ╭───────────────────╮\n│ val               │\n│ ---               │\n│ Float64           │\n╞═══════════════════╡\n│ 1.5               │\n├╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤\n│ 9.899999618530273 │\n╰───────────────────╯\n is None
======== 2 failed, 58964 passed, 2620 skipped, 5976 warnings in 54.84s =========</pre>

python314Packages.daft
<pre>  /build/source/tests/udf/my_funcs.py:11: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/test_session.py::test_session_function_priority_over_catalog
tests/test_session.py::test_session_catalog_function_fallback
  /build/source/tests/udf/my_funcs.py:16: DeprecationWarning: The `@daft.udf` decorator is deprecated since Daft version &gt;= 0.7.0 and will be removed in &gt;= 0.8.0. Please use `@daft.func` and `@daft.cls` instead.
  See the migration guide for more details: https://docs.daft.ai/en/stable/custom-code/migration/
    @daft.udf(return_dtype=daft.DataType.int64())

tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
  /nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/python3.14/subprocess.py:1920: RuntimeWarning: os.fork() was called. os.fork() is incompatible with multithreaded code, and JAX is multithreaded, so this will likely lead to a deadlock.
    self.pid = _fork_exec(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_int_to_long - assert ╭───────╮\n│ id    │\n│ ---   │\n│ Int64 │\n╞═══════╡\n│ 42    │\n├╌╌╌╌╌╌╌┤\n│ 999   │\n╰───────╯\n is None
FAILED tests/io/iceberg/test_iceberg_stats.py::TestBuildIcebergDataSourceTaskStatsEdgeCases::test_type_promotion_float_to_double - assert ╭───────────────────╮\n│ val               │\n│ ---               │\n│ Float64           │\n╞═══════════════════╡\n│ 1.5               │\n├╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤\n│ 9.899999618530273 │\n╰───────────────────╯\n is None
=== 2 failed, 58964 passed, 2620 skipped, 5976 warnings in 138.60s (0:02:18) ===</pre>
