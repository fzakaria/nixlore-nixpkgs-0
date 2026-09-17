From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Thu, 17 Sep 2026 21:04:11 +0000
Message-ID: <564043.c5721201102@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043#issuecomment-5721201102
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564043 --checkout commit`
Commit: `097040f7e12a8c02b59e2f016b62c8a028aa5df2`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- python313Packages.llm-anthropic
- python314Packages.llm-anthropic

  ✅ 134 packages built:

- agentsploit
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- gpt-cli
- ha-mcp
- langgraph-cli
- litellm
- mcp-nixos
- aider-chat-with-browser
- mlflow-server
- oterm
- pdf-mcp
- pentestgpt
- aider-chat-full
- open-webui
- aider-chat-with-help
- python313Packages.anthropic
- python313Packages.chatlas
- python313Packages.databricks-sdk
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.great-tables
- python313Packages.instructor
- python313Packages.jupysql-plugin
- python313Packages.chromadb
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.jupysql
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain-anthropic
- python313Packages.langchain-chroma
- python313Packages.langchain-groq
- python313Packages.langchain-google-genai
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
- python313Packages.langchain-fireworks
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.nemo-relay
- python313Packages.mmengine
- python313Packages.ploomber-core
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.posthog
- python313Packages.sagemaker-mlflow
- python313Packages.shiny
- python313Packages.sphinx-llm
- python314Packages.anthropic
- python314Packages.chatlas
- python313Packages.outlines
- python314Packages.chromadb
- python313Packages.pylitterbot
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.fastmcp
- python314Packages.instructor
- python314Packages.ha-mcp
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.jupysql
- python314Packages.langchain-community
- python314Packages.langchain-classic
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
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
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.langchain-fireworks
- python314Packages.mmcv
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pylitterbot
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- python314Packages.sphinx-llm
- python314Packages.mmengine
- seagoat
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim

---

python313Packages.llm-anthropic
<pre>Check whether the following modules can be imported: llm_anthropic
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/y5cgjdmf3mw3xdh6hamdgx0v8q0aiffs-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/v10c61fhvp6wiq54v1rb704j7rpfnwwj-python3.13-llm-anthropic-0.28/lib/python3.13/site-packages/llm_anthropic.py&quot;, line 4, in &lt;module&gt;
    from llm.models import _partition_tools
ImportError: cannot import name &#x27;_partition_tools&#x27; from &#x27;llm.models&#x27; (/nix/store/q9dk0q1gb1z8np1nhsh05l9696vam1pg-python3.13-llm-0.31.1/lib/python3.13/site-packages/llm/models.py)</pre>

python314Packages.llm-anthropic
<pre>Check whether the following modules can be imported: llm_anthropic
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/18mq7sl8h812w59q8fsiabc1rn0zmqkp-python3.14-llm-anthropic-0.28/lib/python3.14/site-packages/llm_anthropic.py&quot;, line 4, in &lt;module&gt;
    from llm.models import _partition_tools
ImportError: cannot import name &#x27;_partition_tools&#x27; from &#x27;llm.models&#x27; (/nix/store/gpsb7zc16vb9h3vn5665z21nbdn9j8ba-python3.14-llm-0.31.1/lib/python3.14/site-packages/llm/models.py)</pre>
