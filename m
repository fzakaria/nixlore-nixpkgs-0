From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{litellm,llmx}: migrate httpx to httpx2
Date: Sat, 19 Sep 2026 18:43:28 +0000
Message-ID: <565000.c5744444332@nixpkgs.nixlore.dev>
In-Reply-To: <565000@nixpkgs.nixlore.dev>
References: <565000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565000#issuecomment-5744444332
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565000 --checkout commit`
Commit: `f45368cff70dd9666adb10cb2068a25a93ced089`

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-readers-docling
- python313Packages.smolagents
- python314Packages.smolagents
- python314Packages.llama-index-readers-docling

  ✅ 75 packages built:

- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat
- aider-chat-with-playwright
- litellm
- aider-chat-with-help
- aider-chat-full
- python313Packages.banks
- python313Packages.litellm
- python313Packages.dspy
- cai
- python313Packages.llama-cloud
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-cli
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llmx
- python314Packages.banks
- python313Packages.llama-index-vector-stores-qdrant
- python314Packages.litellm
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
- python314Packages.llama-index
- python314Packages.llama-index-readers-database
- python314Packages.dspy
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
- python314Packages.llmx
- python314Packages.llama-index-node-parser-docling
- shell-gpt
- paperless-ngx
- tandoor-recipes
