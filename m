From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-prebuilt: 1.0.9 -> 1.0.10
Date: Thu, 23 Apr 2026 20:55:59 +0000
Message-ID: <512902.c4308008265@nixpkgs.nixlore.dev>
In-Reply-To: <512902@nixpkgs.nixlore.dev>
References: <512902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512902#issuecomment-4308008265
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512902`
Commit: `bf66633c1c6c9380a374ccf8ee0c8d1e9701a366`

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- mlflow-server
- mlflow-server.dist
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
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

  :white_check_mark: 72 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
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
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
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
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist

---

Error logs: `aarch64-darwin`

mlflow-server
<pre>adding &#x27;mlflow/xgboost/_autolog.py&#x27;
adding &#x27;mlflow-3.8.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/METADATA&#x27;
adding &#x27;mlflow-3.8.1.dist-info/WHEEL&#x27;
adding &#x27;mlflow-3.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/top_level.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mlflow-3.8.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/11zw9v43k2can907qfsx0dshs3/source/dist /nix/var/nix/b/11zw9v43k2can907qfsx0dshs3/source
Unpacking to: unpacked/mlflow-3.8.1...OK
Repacking wheel as ./mlflow-3.8.1-py3-none-any.whl...OK
/nix/var/nix/b/11zw9v43k2can907qfsx0dshs3/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.8.1-py3-none-any.whl
  - importlib-metadata!=4.7.0,&lt;9,&gt;=3.7.0 not satisfied by version 9.0.0</pre>

python313Packages.mlflow
<pre>adding &#x27;mlflow/xgboost/_autolog.py&#x27;
adding &#x27;mlflow-3.8.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/METADATA&#x27;
adding &#x27;mlflow-3.8.1.dist-info/WHEEL&#x27;
adding &#x27;mlflow-3.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/top_level.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mlflow-3.8.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/6cwz7rgkabgak203w4znm8axik/source/dist /nix/var/nix/b/6cwz7rgkabgak203w4znm8axik/source
Unpacking to: unpacked/mlflow-3.8.1...OK
Repacking wheel as ./mlflow-3.8.1-py3-none-any.whl...OK
/nix/var/nix/b/6cwz7rgkabgak203w4znm8axik/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.8.1-py3-none-any.whl
  - importlib-metadata!=4.7.0,&lt;9,&gt;=3.7.0 not satisfied by version 9.0.0</pre>

python314Packages.mlflow
<pre>adding &#x27;mlflow/xgboost/_autolog.py&#x27;
adding &#x27;mlflow-3.8.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/METADATA&#x27;
adding &#x27;mlflow-3.8.1.dist-info/WHEEL&#x27;
adding &#x27;mlflow-3.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/top_level.txt&#x27;
adding &#x27;mlflow-3.8.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built mlflow-3.8.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/1sjdcnpsn52xydql4w49mbs6ys/source/dist /nix/var/nix/b/1sjdcnpsn52xydql4w49mbs6ys/source
Unpacking to: unpacked/mlflow-3.8.1...OK
Repacking wheel as ./mlflow-3.8.1-py3-none-any.whl...OK
/nix/var/nix/b/1sjdcnpsn52xydql4w49mbs6ys/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.8.1-py3-none-any.whl
  - importlib-metadata!=4.7.0,&lt;9,&gt;=3.7.0 not satisfied by version 9.0.0</pre>
