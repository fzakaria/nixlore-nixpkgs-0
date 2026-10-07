From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anthropic: 1.6.0 -> 1.8.0
Date: Wed, 07 Oct 2026 20:59:38 +0000
Message-ID: <567682.c6046745390@nixpkgs.nixlore.dev>
In-Reply-To: <567682@nixpkgs.nixlore.dev>
References: <567682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567682#issuecomment-6046745390
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567682 --checkout commit`
Commit: `cd4fa6e4951c87c5f9021f86b1f9c3543caa0d00`

---
### `aarch64-darwin`

  ❌ 49 packages failed to build:

- langgraph-cli
- mlflow-server
- open-webui
- python313Packages.daft
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-chroma
- python314Packages.langchain-deepseek
- python314Packages.langchain-google-genai
- python314Packages.langchain-fireworks
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-mongodb
- python314Packages.langchain-sail
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.langsmith
- python314Packages.langchain-perplexity
- python314Packages.mlflow-skinny
- python314Packages.daft
- python314Packages.mlflow-tracing
- python314Packages.nemo-relay
- python314Packages.mlflow
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- python314Packages.sphinx-llm
- python314Packages.mmcv
- python314Packages.mmengine

  ✅ 89 packages built:

- agentsploit
- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-playwright
- gpt-cli
- ha-mcp
- litellm
- mcp-nixos
- aider-chat-with-browser
- oterm
- pdf-mcp
- pentestgpt
- aider-chat-with-help
- aider-chat-full
- python313Packages.anthropic
- python313Packages.databricks-sdk
- python313Packages.fastmcp
- python313Packages.chatlas
- python313Packages.great-tables
- python313Packages.instructor
- python313Packages.ha-mcp
- python313Packages.chromadb
- python313Packages.jupysql
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain-chroma
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.jupysql-plugin
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-sail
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
- python313Packages.langchain-huggingface
- python313Packages.llm-anthropic
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.langchain-fireworks
- python313Packages.mmcv
- python313Packages.nemo-relay
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.sagemaker-mlflow
- python313Packages.pylitterbot
- python313Packages.shiny
- python314Packages.anthropic
- python313Packages.sphinx-llm
- python313Packages.mmengine
- python314Packages.chatlas
- python314Packages.chromadb
- python314Packages.fastmcp
- python314Packages.instructor
- python313Packages.outlines
- python314Packages.jupysql-plugin
- python314Packages.ha-mcp
- python314Packages.jupysql
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llm-anthropic
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pylitterbot
- tftui
- seagoat
- vectorcode
- vimPlugins.vectorcode-nvim

---

python314Packages.langsmith
<pre>  /nix/var/nix/b/35bvq5384fkyd204rcgvfj2zly/source/python/tests/unit_tests/test_run_trees.py:120: PydanticDeprecatedSince20: The `json` method is deprecated; use `model_dump_json` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    d = json.loads(run_tree.json())

tests/unit_tests/test_run_trees.py::test_json_serializable
  /nix/var/nix/b/35bvq5384fkyd204rcgvfj2zly/source/python/tests/unit_tests/test_run_trees.py:123: PydanticDeprecatedSince20: The `dict` method is deprecated; use `model_dump` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    d = run_tree.dict()

tests/unit_tests/test_run_trees.py::test_json_serializable
  /nix/var/nix/b/35bvq5384fkyd204rcgvfj2zly/source/python/tests/unit_tests/test_run_trees.py:125: PydanticDeprecatedSince20: The `json` method is deprecated; use `model_dump_json` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    d = json.loads(run_tree.json())

tests/unit_tests/wrappers/test_livekit.py::TestAutomaticSessionReport::test_configured_processor_installs_the_same_automatic_hook
  /nix/var/nix/b/35bvq5384fkyd204rcgvfj2zly/source/python/tests/unit_tests/wrappers/test_livekit.py:737: LangSmithBetaWarning: Function configure_livekit is in beta.
    proc = configure_livekit(downstream_processor=MagicMock())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_replica_compression.py::test_admission_under_concurrency_never_mixes_destinations - AssertionError: {&#x27;https://d&#x27;}
= 1 failed, 1616 passed, 8 skipped, 243 deselected, 1 xfailed, 25 warnings in 158.75s (0:02:38) =
Attachments are not supported when use_multipart_endpoint is False</pre>
