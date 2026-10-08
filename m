From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 22:21:08 +0000
Message-ID: <571871.r5463557014@nixpkgs.nixlore.dev>
In-Reply-To: <571871@nixpkgs.nixlore.dev>
References: <571871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571871#pullrequestreview-5463557014
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `go_1_27` and `go_1_27.tests` on all three major platforms. everything seems fine.

also did the nixpkgs-review dance, and it seems fine. ghui failure is in their npm deps hash, unrelated to go.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571871`
Commit: `423bc95d0ed475b23dada7d1f9a6a6b66e9bede3`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- ghui

  ✅ 70 packages built:

- aider-chat-with-help
- blowfish-tools
- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- go_1_27
- gsd
- hugo
- libretranslate (python313Packages.libretranslate)
- navidrome
- aider-chat-full
- pocket-id
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- newelle
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.kokoro
- alpaca
- python313Packages.k-diffusion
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
- python313Packages.lerobot
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.skrl
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.wandb
- python313Packages.textacy
- python314Packages.spacy-loggers
- tts
- victoriametrics
- python314Packages.k-diffusion
- vmagent
- python314Packages.wandb
- vikunja

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
