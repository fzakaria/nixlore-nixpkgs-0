From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-sdk: 0.3.2 -> 0.3.3
Date: Mon, 26 Jan 2026 02:34:16 +0000
Message-ID: <483738.c3797665578@nixpkgs.nixlore.dev>
In-Reply-To: <483738@nixpkgs.nixlore.dev>
References: <483738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483738#issuecomment-3797665578
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483738`
Commit: `0fda106b08c24388e95ff7bdd6df01ae58fac62d`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

  :white_check_mark: 80 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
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
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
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
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-sdk
- python314Packages.langgraph-sdk.dist
- python314Packages.langgraph.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---

Error logs: `aarch64-darwin`

python314Packages.langchain-mongodb
<pre>/nix/store/ak9wgydy2c3238kx67w4z7f5vdvhqikp-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/callbacks/manager.py:32: in &lt;module&gt;
    from langchain_core.messages import BaseMessage, get_buffer_string
/nix/store/ak9wgydy2c3238kx67w4z7f5vdvhqikp-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/messages/__init__.py:6: in &lt;module&gt;
    from langchain_core.utils.utils import LC_AUTO_PREFIX, LC_ID_PREFIX, ensure_id
/nix/store/ak9wgydy2c3238kx67w4z7f5vdvhqikp-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/utils.py:19: in &lt;module&gt;
    from langchain_core.utils.pydantic import (
/nix/store/ak9wgydy2c3238kx67w4z7f5vdvhqikp-python3.14-langchain-core-1.2.5/lib/python3.14/site-packages/langchain_core/utils/pydantic.py:41: in &lt;module&gt;
    from pydantic.v1 import BaseModel as BaseModelV1
/nix/store/7c8ljzn2ryv6pnrpmvvljsd6cjj704g0-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/v1/__init__.py:138: in &lt;module&gt;
    warnings.warn(
E   UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
=========================== short test summary info ============================
ERROR tests/unit_tests/test_cache.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_chat_message_histories.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_imports.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_retrievers.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_tools.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
ERROR tests/unit_tests/test_vectorstores.py - UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3....
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 0.26s ===============================</pre>
