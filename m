From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.0 -> 1.27.1
Date: Fri, 04 Sep 2026 01:27:01 +0000
Message-ID: <559618.c5534356167@nixpkgs.nixlore.dev>
In-Reply-To: <559618@nixpkgs.nixlore.dev>
References: <559618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559618#issuecomment-5534356167
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559618`
Commit: `03335609f036c76f18df379369f92b57973fea73`

---
### `x86_64-linux`

  :x: 51 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- alpaca
- libretranslate
- newelle
- owocr
- paperless-ngx
- python313Packages.skrl
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.libretranslate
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
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.translatehtml

  :white_check_mark: 69 packages built:

- dnscontrol
- evcc
- go-arch-lint
- go_1_27 (go_latest)
- gogcli
- golangci-lint
- golangci-lint-langserver
- gopls
- govulncheck
- ktailctl
- matcha
- moor
- pocket-id
- python313Packages.argos-translate-files
- python313Packages.argostranslate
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
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.langchain-fireworks
- python314Packages.spacy-loggers
- python314Packages.wandb
- wakapi
- ycmd

---

python314Packages.spacy
<pre>when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
FAILED lib/python3.14/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_pipe[2] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt; at 0x7fffdeeea400&gt;
when serializing tuple item 2
when serializing dict item &#x27;a&#x27;
when serializing tuple item 0
when serializing tuple item 4
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
FAILED lib/python3.14/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_make_doc_actual[2] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt; at 0x7fffdeeea400&gt;
when serializing tuple item 2
when serializing dict item &#x27;a&#x27;
when serializing tuple item 0
when serializing tuple item 4
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
= 3 failed, 3581 passed, 565 skipped, 24 xfailed, 7 xpassed, 8416 warnings in 101.75s (0:01:41) =</pre>
