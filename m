From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uuid-utils: 0.16.1 -> 0.17.0
Date: Tue, 14 Jul 2026 18:03:35 +0000
Message-ID: <541859.c4972400423@nixpkgs.nixlore.dev>
In-Reply-To: <541859@nixpkgs.nixlore.dev>
References: <541859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541859#issuecomment-4972400423
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541859 --checkout commit`
Commit: `82b4d7e34c1a2fe9afffc74ad19fa71facc459eb`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.langchain-chroma
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 75 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- python313Packages.databricks-sdk
- python313Packages.great-tables
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain-fireworks
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.langsmith
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python313Packages.shiny
- python313Packages.uuid-utils
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-fireworks
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.langsmith
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- python314Packages.uuid-utils

---

Error logs: `aarch64-darwin`

mlflow-server
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/21832kswhkszv9x3mbszirl4q4/dist /nix/var/nix/b/21832kswhkszv9x3mbszirl4q4
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/21832kswhkszv9x3mbszirl4q4
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python313Packages.mlflow
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/7x876ndsl318a7ndn756d0y4s1/dist /nix/var/nix/b/7x876ndsl318a7ndn756d0y4s1
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/7x876ndsl318a7ndn756d0y4s1
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python314Packages.mlflow
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/10hfizz0ac63c32av1bx4p0dil/dist /nix/var/nix/b/10hfizz0ac63c32av1bx4p0dil
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/10hfizz0ac63c32av1bx4p0dil
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>
