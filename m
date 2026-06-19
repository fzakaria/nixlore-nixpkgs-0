From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_*: set strictDeps for withPackages/JIT
Date: Fri, 19 Jun 2026 21:05:21 +0000
Message-ID: <533324.c4754704015@nixpkgs.nixlore.dev>
In-Reply-To: <533324@nixpkgs.nixlore.dev>
References: <533324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533324#issuecomment-4754704015
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533324`
Commit: `fa51a0aad93115024e9ec3db0d838dcd14a9ed0c`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- postgresql19Packages.omnigres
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
- python314Packages.langgraph-cli
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

  :white_check_mark: 52 packages built:

- discourse
- discourseAllPlugins
- froide
- haskellPackages.haskell-pgmq
- langgraph-cli (python313Packages.langgraph-cli)
- mlflow-server
- open-webui
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- postgresql_18_jit
- postgresql_19_jit
- python313Packages.daft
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
- python313Packages.sagemaker-mlflow
- python313Packages.torchtune
- python313Packages.txtai
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-prebuilt
- python314Packages.pgvector
- python314Packages.txtai
- umap

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.omnigres

  :white_check_mark: 72 packages built:

- discourse
- discourseAllPlugins
- froide
- haskellPackages.haskell-pgmq
- langgraph-cli (python313Packages.langgraph-cli)
- mlflow-server
- open-webui
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- postgresql_18_jit
- postgresql_19_jit
- python313Packages.daft
- python313Packages.databricks-sdk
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
- python313Packages.sagemaker-mlflow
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
- python314Packages.sagemaker-mlflow
- python314Packages.txtai
- umap

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- postgresql19Packages.omnigres

  :white_check_mark: 6 packages built:

- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- postgresql_18_jit
- postgresql_19_jit

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- postgresql19Packages.omnigres

  :white_check_mark: 6 packages built:

- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- postgresql_18_jit
- postgresql_19_jit

---

postgresql19Packages.omnigres
<pre>creating &#x27;/build/source/build/languages/python/omni_http/dist/.tmp-bsl7kw0f/omni_http-0.1.0-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;omni_http/__init__.py&#x27;
adding &#x27;omni_http/omni_http.py&#x27;
adding &#x27;omni_http/omni_httpd/__init__.py&#x27;
adding &#x27;omni_http/omni_httpd/flask.py&#x27;
adding &#x27;omni_http-0.1.0.dist-info/METADATA&#x27;
adding &#x27;omni_http-0.1.0.dist-info/WHEEL&#x27;
adding &#x27;omni_http-0.1.0.dist-info/top_level.txt&#x27;
adding &#x27;omni_http-0.1.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built omni_python-0.1.0.tar.gz and omni_python-0.1.0-py3-none-any.whl
[ 78%] Built target py_omni_python
Successfully built omni_http-0.1.0.tar.gz and omni_http-0.1.0-py3-none-any.whl
[ 78%] Built target h2o
[ 78%] Built target py_omni_http
[ 78%] Linking C static library libpcre2-8.a
[ 78%] Built target pcre2-8-static
[ 78%] Linking CXX executable inja
[ 78%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>

python314Packages.langgraph
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
1.02s call     tests/test_runtime.py::test_cancel_ainvoke_with_sync_node
1.01s call     tests/test_runtime.py::test_drain_then_cancel_after_graceful_timeout
0.41s call     tests/test_retry.py::test_arun_with_retry_timeout_observer_emits_progress_on_heartbeat
0.35s call     tests/test_retry.py::test_arun_with_retry_observer_emits_finish_before_retry_backoff
0.31s call     tests/test_retry.py::test_state_graph_add_node_timeout_composes_with_retry
=========================== short test summary info ============================
FAILED tests/test_retry.py::test_error_handler_resumes_after_crash_multiple_nodes - assert 0 == 1
=========== 1 failed, 817 passed, 4 skipped, 127 warnings in 14.32s ============
stopping postgresql
waiting for server to shut down....2026-06-19 19:04:09.785 UTC [444] LOG:  received fast shutdown request
2026-06-19 19:04:09.795 UTC [444] LOG:  aborting any active transactions
2026-06-19 19:04:09.797 UTC [444] LOG:  background worker &quot;logical replication launcher&quot; (PID 450) exited with exit code 1
2026-06-19 19:04:09.797 UTC [445] LOG:  shutting down
2026-06-19 19:04:09.805 UTC [445] LOG:  checkpoint starting: shutdown immediate
..2026-06-19 19:04:12.736 UTC [445] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.048 s, sync=2.832 s, total=2.940 s; sync files=308, longest=0.023 s, average=0.010 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915790, redo lsn=0/1915790
2026-06-19 19:04:12.746 UTC [444] LOG:  database system is shut down
 done
server stopped</pre>

---

postgresql19Packages.omnigres
<pre> 2210 |             DH_free(dh);
      |             ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/dh.h:211:1: note: &#x27;DH_free&#x27; has been explicitly marked deprecated here
  211 | OSSL_DEPRECATEDIN_3_0 void DH_free(DH *dh);
      | ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/macros.h:229:31: note: expanded from macro &#x27;OSSL_DEPRECATEDIN_3_0&#x27;
  229 | #define OSSL_DEPRECATEDIN_3_0 OSSL_DEPRECATED(3.0)
      |                               ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
   61 | #define OSSL_DEPRECATED(since) __attribute__((deprecated))
      |                                               ^
2 warnings generated.
2 warnings generated.
[ 51%] Linking C executable h2o
[ 51%] Built target h2o
[ 51%] Linking C static library libpcre2-8.a
[ 51%] Built target pcre2-8-static
[ 51%] Linking CXX executable inja
[ 51%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>

---

Did not check any of these failures, but I doubt they were introduced with this change.
