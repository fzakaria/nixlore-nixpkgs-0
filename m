From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langgraph-{checkpoint,-checkpoint-mongodb}: update and fix from python update script
Date: Mon, 23 Feb 2026 22:13:15 +0000
Message-ID: <493459.c3947616822@nixpkgs.nixlore.dev>
In-Reply-To: <493459@nixpkgs.nixlore.dev>
References: <493459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493459#issuecomment-3947616822
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493459`
Commit: `0ddc821bcaed6265ff9bbf98f63f08c13483ba27`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

  :white_check_mark: 92 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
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
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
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
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-checkpoint.dist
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

---

Error logs: `x86_64-linux`

python313Packages.sagemaker-mlflow
<pre>            &quot;max_iter&quot;: 1000,
            &quot;multi_class&quot;: &quot;auto&quot;,
            &quot;random_state&quot;: 8888,
        }

        # Train the model
&gt;       lr = LogisticRegression(**params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       TypeError: LogisticRegression.__init__() got an unexpected keyword argument &#x27;multi_class&#x27;

test/integration/utils/sklearn_utils.py:22: TypeError
=============================== warnings summary ===============================
test/integration/tests/test_model_registry.py::TestModelRegistry::test_model_registry
  /nix/store/mq63jwgk21apyfy71qwsnqgk142vfh1s-python3.13-mlflow-3.8.1/lib/python3.13/site-packages/mlflow/tracking/_tracking_service/utils.py:178: FutureWarning: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) will be deprecated in February 2026. Consider transitioning to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to take advantage of the latest MLflow features. See https://github.com/mlflow/mlflow/issues/18534 for more details and migration guidance. For migrating existing data, https://github.com/mlflow/mlflow-export-import can be used.
    return FileStore(store_uri, store_uri)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/tests/test_model_registry.py::TestModelRegistry::test_model_registry - TypeError: LogisticRegression.__init__() got an unexpected keyword argument...
============ 1 failed, 49 passed, 14 deselected, 1 warning in 1.74s ============</pre>

python314Packages.sagemaker-mlflow
<pre>
        # Train the model
&gt;       lr = LogisticRegression(**params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       TypeError: LogisticRegression.__init__() got an unexpected keyword argument &#x27;multi_class&#x27;

test/integration/utils/sklearn_utils.py:22: TypeError
=============================== warnings summary ===============================
test/integration/tests/test_model_registry.py::TestModelRegistry::test_model_registry
  /nix/store/in9847h9yx27haxi196h9if63ng0hpn7-python3.14-mlflow-3.8.1/lib/python3.14/site-packages/mlflow/tracking/_tracking_service/utils.py:178: FutureWarning: The filesystem tracking backend (e.g., &#x27;./mlruns&#x27;) will be deprecated in February 2026. Consider transitioning to a database backend (e.g., &#x27;sqlite:///mlflow.db&#x27;) to take advantage of the latest MLflow features. See https://github.com/mlflow/mlflow/issues/18534 for more details and migration guidance. For migrating existing data, https://github.com/mlflow/mlflow-export-import can be used.
    return FileStore(store_uri, store_uri)

test/integration/tests/test_model_registry.py::TestModelRegistry::test_model_registry
  /nix/store/in9847h9yx27haxi196h9if63ng0hpn7-python3.14-mlflow-3.8.1/lib/python3.14/site-packages/mlflow/utils/yaml_utils.py:43: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(yaml_file_name, mode=&quot;w&quot;, encoding=ENCODING) as yaml_file:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/tests/test_model_registry.py::TestModelRegistry::test_model_registry - TypeError: LogisticRegression.__init__() got an unexpected keyword argument...
=========== 1 failed, 49 passed, 14 deselected, 2 warnings in 1.67s ============</pre>
