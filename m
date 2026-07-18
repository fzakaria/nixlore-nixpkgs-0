From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-containerregistry: drop deprecated msrestazure dependency
Date: Sat, 18 Jul 2026 11:14:17 +0000
Message-ID: <543182.c5011043432@nixpkgs.nixlore.dev>
In-Reply-To: <543182@nixpkgs.nixlore.dev>
References: <543182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543182#issuecomment-5011043432
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543182`
Commit: [`76ac2a2a9e3398e032dd17cdc75fd20c3dbd3f84`](https://github.com/NixOS/nixpkgs/commit/76ac2a2a9e3398e032dd17cdc75fd20c3dbd3f84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76ac2a2a9e3398e032dd17cdc75fd20c3dbd3f84..pull/543182/head))
Merge: [`73c778298991303f9925f850e88c02f7aa0f5a64`](https://github.com/NixOS/nixpkgs/commit/73c778298991303f9925f850e88c02f7aa0f5a64)

Triggered by @RobbeDeWaele (71169585)
Logs: https://github.com/RobbeDeWaele/nixpkgs-review-gha/actions/runs/29641041665/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- python313Packages.llama-index-node-parser-docling
- python313Packages.textnets
- python314Packages.llama-index-node-parser-docling
- python314Packages.textnets
:white_check_mark: 96 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- libretranslate (python314Packages.libretranslate)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.azure-containerregistry
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.langchain-fireworks
- python313Packages.libretranslate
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
- python313Packages.llama-index-readers-database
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
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.azure-containerregistry
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.kokoro
- python314Packages.langchain-fireworks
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
- python314Packages.llama-index-readers-database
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
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.translatehtml
- python314Packages.wandb

---
### `aarch64-linux`
:x: 5 packages failed to build:

- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python313Packages.textnets
- python314Packages.llama-index-node-parser-docling
- python314Packages.textnets
:white_check_mark: 95 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- libretranslate (python314Packages.libretranslate)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.azure-containerregistry
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.langchain-fireworks
- python313Packages.libretranslate
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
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
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.azure-containerregistry
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.kokoro
- python314Packages.langchain-fireworks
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
- python314Packages.llama-index-readers-database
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
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.translatehtml
- python314Packages.wandb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- python313Packages.llama-index-node-parser-docling
- python313Packages.textnets
- python314Packages.llama-index-node-parser-docling
- python314Packages.textnets
:white_check_mark: 87 packages built:

- libretranslate (python314Packages.libretranslate)
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.azure-containerregistry
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.k-diffusion
- python313Packages.langchain-fireworks
- python313Packages.libretranslate
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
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
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.azure-containerregistry
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.langchain-fireworks
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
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
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.translatehtml
- python314Packages.wandb
