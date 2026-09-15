From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.98.0 -> 1.100.1, anchor updateScript version regex
Date: Tue, 15 Sep 2026 12:46:58 +0000
Message-ID: <563504.c5680399881@nixpkgs.nixlore.dev>
In-Reply-To: <563504@nixpkgs.nixlore.dev>
References: <563504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563504#issuecomment-5680399881
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran it on `x86_64-linux` — all green, no build failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563504`
Commit: `8ac77c0fd323c7bc77fea6a5360dde988137023d`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python314Packages.crawl4ai
- python313Packages.crawl4ai

  ✅ 83 packages built:

- cai
- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-playwright
- litellm
- aider-chat-with-browser
- crewai
- newelle
- aider-chat-with-help
- aider-chat-full
- python313Packages.litellm
- python313Packages.banks
- paperless-ngx
- python313Packages.llama-cloud
- python313Packages.llama-index-core
- python313Packages.crewai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-google-genai
- python314Packages.banks
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-readers-docling
- python314Packages.litellm
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.smolagents
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-database
- python314Packages.crewai
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-vector-stores-qdrant
- python313Packages.txtai
- shell-gpt
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-node-parser-docling
- python314Packages.smolagents
- python314Packages.txtai
- vimPlugins.aider-nvim
- tandoor-recipes

`python313Packages.crawl4ai` and `python314Packages.crawl4ai` are marked `broken` in nixpkgs independently of this change, so `nixpkgs-review` skipped them rather than attempting a build.

Note this is a Linux run on a throwaway VM; the `aarch64-darwin` box in the PR body's build checkbox is my local machine. `nixosTests.litellm` is still not covered — happy to run it if you'd like it before merge.
