From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain: 1.2.12 -> 1.2.13
Date: Sat, 21 Mar 2026 16:37:40 +0000
Message-ID: <501845.c4103687340@nixpkgs.nixlore.dev>
In-Reply-To: <501845@nixpkgs.nixlore.dev>
References: <501845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501845#issuecomment-4103687340
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501845`
Commit: `f2ac72d43efbdb9a1fdfe208307bc023ea0609ff`

---
### `aarch64-darwin`

  :x: 24 packages failed to build:

- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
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
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

  :white_check_mark: 52 packages built:

- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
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
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---

Error logs: `aarch64-darwin`

python313Packages.databricks-sdk
<pre>adding &#x27;databricks/sdk/service/sharing.py&#x27;
adding &#x27;databricks/sdk/service/sql.py&#x27;
adding &#x27;databricks/sdk/service/tags.py&#x27;
adding &#x27;databricks/sdk/service/vectorsearch.py&#x27;
adding &#x27;databricks/sdk/service/workspace.py&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/licenses/NOTICE&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/METADATA&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/WHEEL&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/top_level.txt&#x27;
adding &#x27;databricks_sdk-0.100.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built databricks_sdk-0.100.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for databricks_sdk-0.100.0-py3-none-any.whl
  - protobuf!=5.26.*,!=5.27.*,!=5.28.*,!=5.29.0,!=5.29.1,!=5.29.2,!=5.29.3,!=5.29.4,!=6.30.0,!=6.30.1,!=6.31.0,&lt;7.0,&gt;=4.25.8 not satisfied by version 7.34.0</pre>
