From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] python3Packages.lang{chain,graph,smith}-*: fixes
Date: Fri, 20 Nov 2026 21:12:39 +0000
Message-ID: <590152.c7050745445@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152#issuecomment-7050745445
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590152 --checkout commit`
Commit: `92975fb523f57ce51828f58fb353ab678a9a4e62`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- headroom

  ✅ 110 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-help
- langgraph-cli
- mlflow-server
- aider-chat-with-browser
- open-webui
- aider-chat-full
- python313Packages.databricks-sdk
- python313Packages.great-tables
- python313Packages.jupysql-plugin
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
- python313Packages.daft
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
- python313Packages.jupysql
- python313Packages.langgraph-cli
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.langsmith
- python313Packages.langgraph-prebuilt
- python313Packages.langchain-huggingface
- python313Packages.mlflow-tracing
- python313Packages.mlflow-skinny
- python313Packages.mlflow
- python313Packages.nemo-relay
- python313Packages.langchain-fireworks
- python313Packages.mmcv
- python313Packages.sagemaker-mlflow
- python313Packages.shiny
- python313Packages.sphinx-llm
- python313Packages.ploomber-core
- python313Packages.posthog
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python313Packages.mmengine
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.jupysql
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-mongodb
- python314Packages.langchain-sail
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-cli
- python314Packages.langgraph-sdk
- python314Packages.langgraph-runtime-inmem
- python314Packages.langsmith
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.daft
- python314Packages.langchain-fireworks
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- python314Packages.sphinx-llm
- tftui
- python314Packages.mmengine
- python314Packages.mlflow
- python314Packages.mmcv
- vectorcode
- vimPlugins.vectorcode-nvim

---

headroom
<pre>tests/test_proxy_loopback_gating.py::test_debug_memory_is_available_to_loopback_published_container_host
tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/9fqg3s4kb2n5a8qrp49w468y2zgmcbi5-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_responses_subpath_backend_api_responses__sub_path__get for function backend_api_responses_subpath at /nix/var/nix/builds/nix-96344-245301972/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_proxy_loopback_gating.py::test_debug_memory_is_available_to_loopback_published_container_host
tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/9fqg3s4kb2n5a8qrp49w468y2zgmcbi5-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/var/nix/builds/nix-96344-245301972/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_proxy_loopback_gating.py::test_debug_memory_is_available_to_loopback_published_container_host
tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/9fqg3s4kb2n5a8qrp49w468y2zgmcbi5-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/var/nix/builds/nix-96344-245301972/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_storage_backends.py::test_create_storage_builtin_entrypoint_and_fallback - sqlite3.OperationalError: attempt to write a readonly database
= 1 failed, 19010 passed, 576 skipped, 80 deselected, 6363 warnings, 12 subtests passed in 3132.03s (0:52:12) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
