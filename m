From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlmodel: 0.0.38 -> 0.0.39
Date: Sun, 09 Aug 2026 20:20:02 +0000
Message-ID: <535797.c5233657004@nixpkgs.nixlore.dev>
In-Reply-To: <535797@nixpkgs.nixlore.dev>
References: <535797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535797#issuecomment-5233657004
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535797`
Commit: `b40e31b17d12f7a545ede705164c1232196ef6fc`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.torchtune
- snakemake

  :x: 1 package failed to build:

- python313Packages.daft

  :white_check_mark: 66 packages built:

- langgraph-cli
- leet-helix
- mlflow-server
- open-webui
- python313Packages.databricks-sdk
- python313Packages.executorch
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.pgvector
- python313Packages.reflex
- python313Packages.sagemaker-mlflow
- python313Packages.sqlalchemy-file
- python313Packages.sqlmodel
- python313Packages.starlette-admin
- python313Packages.txtai
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.pgvector
- python314Packages.reflex
- python314Packages.sagemaker-mlflow
- python314Packages.sqlalchemy-file
- python314Packages.sqlmodel
- python314Packages.starlette-admin
- python314Packages.txtai

---

python313Packages.daft
<pre>
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
tests/udf/test_row_wise_udf.py::test_row_wise_udf_with_ray_options
  /nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/subprocess.py:1921: RuntimeWarning: os.fork() was called. os.fork() is incompatible with multithreaded code, and JAX is multithreaded, so this will likely lead to a deadlock.
    self.pid = _fork_exec(

tests/io/test_datasource_join.py::test_join_select_does_not_panic
tests/io/test_datasource_join.py::test_join_select_does_not_panic
tests/io/test_datasource_join.py::test_join_groupby_agg_does_not_panic
tests/io/test_datasource_join.py::test_join_groupby_agg_does_not_panic
tests/io/test_datasource_join.py::test_multi_join_agg_does_not_panic
tests/io/test_datasource_join.py::test_multi_join_agg_does_not_panic
tests/io/test_datasource_join.py::test_multi_join_agg_does_not_panic
  /nix/store/w9y38yvp45hm2lidz09qrpd6pbhzg291-python3.13-daft-0.7.23/lib/python3.13/site-packages/daft/io/__internal.py:41: DeprecationWarning: _InMemoryTask.get_micro_partitions() is deprecated — override &#x27;async def read()&#x27; instead.
    async for item in async_iter:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_url_upload_local.py::test_upload_local_no_write_permissions - Failed: DID NOT RAISE DaftCoreException
=== 1 failed, 58833 passed, 2620 skipped, 5156 warnings in 279.15s (0:04:39) ===</pre>
