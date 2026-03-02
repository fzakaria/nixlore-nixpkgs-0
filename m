From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.1 -> 0.8.2
Date: Mon, 02 Mar 2026 12:55:13 +0000
Message-ID: <494613.c3984230396@nixpkgs.nixlore.dev>
In-Reply-To: <494613@nixpkgs.nixlore.dev>
References: <494613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494613#issuecomment-3984230396
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results look better now:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494613`
Commit: `0f9917cf36837f1eab1de0d0a8c4de32a1cc3f4b`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 103 packages built:

- discourse
- discourseAllPlugins
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- postgresql14Packages.pgvector
- postgresql15Packages.pgvector
- postgresql16Packages.pgvector
- postgresqlPackages.pgvector (postgresql17Packages.pgvector)
- postgresql18Packages.pgvector
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>  931 |   ET_INTERNAL_SWITCH_CASE(                                             \
      |   ^~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/../executorch/runtime/core/exec_aten/util/scalar_type_util.h:957:3: note: in expansion of macro ‘ET_INTERNAL_SWITCH_CASE_INT_TYPES’
  957 |   ET_INTERNAL_SWITCH_CASE_INT_TYPES(CTYPE_ALIAS, __VA_ARGS__) \
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/../executorch/runtime/core/exec_aten/util/scalar_type_util.h:1128:7: note: in expansion of macro ‘ET_INTERNAL_SWITCH_CASE_REAL_TYPES’
 1128 |       ET_INTERNAL_SWITCH_CASE_REAL_TYPES(CTYPE_ALIAS, __VA_ARGS__))
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/kernels/optimized/cpu/op_sub.cpp:79:9: note: in expansion of macro ‘ET_SWITCH_REAL_TYPES’
   79 |         ET_SWITCH_REAL_TYPES(scalar_type, ctx, op_name, CTYPE_SCALAR, [&amp;]() {
      |         ^~~~~~~~~~~~~~~~~~~~
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
[100%] Linking CXX static library liboptimized_kernels.a
[100%] Built target optimized_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

no regressions.
