From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.106.4 -> 1.106.6
Date: Fri, 30 Oct 2026 20:40:49 +0000
Message-ID: <581105.c6533022522@nixpkgs.nixlore.dev>
In-Reply-To: <581105@nixpkgs.nixlore.dev>
References: <581105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581105#issuecomment-6533022522
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581105`
Commit: `5cf353aaf5680d44413b1bbbe2b41825b0097958`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cai

  ✅ 70 packages built:

- python313Packages.litellm-proxy-extras
- litellm
- python313Packages.litellm
- python313Packages.banks
- python313Packages.dspy
- newelle
- python313Packages.llama-index-core
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-legacy
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-readers-json
- python313Packages.llama-cloud
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-cli
- python313Packages.llama-index
- python314Packages.banks
- python313Packages.llama-index-llms-ollama
- python314Packages.litellm
- python314Packages.litellm-proxy-extras
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-cli
- python314Packages.llama-index
- python314Packages.llama-index-core
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-legacy
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-readers-txtai
- python313Packages.llama-index-vector-stores-faiss
- shell-gpt
- python313Packages.llama-index-readers-file
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.dspy
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-embeddings-huggingface
- paperless-ngx
- tandoor-recipes

---

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 14.03s ==================

Total CAI Session Cost: $0.000000</pre>
