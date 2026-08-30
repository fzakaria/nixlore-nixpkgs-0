From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.97.0 -> 1.98.0
Date: Sun, 30 Aug 2026 12:17:14 +0000
Message-ID: <557939.c5468631176@nixpkgs.nixlore.dev>
In-Reply-To: <557939@nixpkgs.nixlore.dev>
References: <557939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557939#issuecomment-5468631176
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557939`
Commit: `b46b54da589d3e447fbf9d7d42bfd454c7199e87`

---
### `x86_64-linux`

  :x: 81 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- cai
- crewai
- newelle
- paperless-ngx
- python313Packages.banks
- python313Packages.crewai
- python313Packages.litellm
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.banks
- python314Packages.crewai
- python314Packages.litellm
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.smolagents
- python314Packages.txtai
- shell-gpt
- tandoor-recipes

  :white_check_mark: 1 package built:

- litellm

---

python313Packages.litellm
<pre>   Compiling aws-smithy-runtime v1.12.0
   Compiling aws-runtime v1.8.1
   Compiling aws-sdk-sts v1.108.0
   Compiling aws-config v1.9.0
   Compiling litellm-core v0.1.0 (/build/source/litellm-rust/crates/core)
   Compiling litellm-ai-gateway v0.1.0 (/build/source/litellm-rust/crates/ai-gateway)
    Finished `release` profile [optimized] target(s) in 1m 58s
📦 Including files matching &quot;litellm/proxy/_experimental/out/**&quot;
📦 Built wheel for CPython 3.13 to /build/source/dist/litellm-1.98.0-cp313-cp313-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/litellm-1.98.0...OK
Repacking wheel as ./litellm-1.98.0-cp313-cp313-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 2 minutes 3 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for litellm-1.98.0-cp313-cp313-linux_x86_64.whl
  - boto3 not installed</pre>

python314Packages.litellm
<pre>   Compiling aws-smithy-runtime v1.12.0
   Compiling aws-runtime v1.8.1
   Compiling aws-sdk-sts v1.108.0
   Compiling aws-config v1.9.0
   Compiling litellm-core v0.1.0 (/build/source/litellm-rust/crates/core)
   Compiling litellm-ai-gateway v0.1.0 (/build/source/litellm-rust/crates/ai-gateway)
    Finished `release` profile [optimized] target(s) in 1m 57s
📦 Including files matching &quot;litellm/proxy/_experimental/out/**&quot;
📦 Built wheel for CPython 3.14 to /build/source/dist/litellm-1.98.0-cp314-cp314-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/litellm-1.98.0...OK
Repacking wheel as ./litellm-1.98.0-cp314-cp314-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 2 minutes 3 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for litellm-1.98.0-cp314-cp314-linux_x86_64.whl
  - boto3 not installed</pre>
