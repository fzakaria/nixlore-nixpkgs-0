From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: replace `cudatookit`, enable structuredAttrs
Date: Fri, 17 Jul 2026 23:23:51 +0000
Message-ID: <540127.c5008466888@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127#issuecomment-5008466888
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540127 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `e0fbfb3f94473fc468c62bab05574be59cdc4ceb`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- docling
- docling-serve
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.llama-index-readers-docling

  :x: 6 packages failed to build:

- python313Packages.daft
- python313Packages.docling-ibm-models
- python313Packages.txtai
- python314Packages.daft
- python314Packages.docling-ibm-models
- python314Packages.txtai

  :white_check_mark: 59 packages built:

- aider-chat-full
- aider-chat-with-help
- exo
- heretic (python314Packages.heretic-llm)
- libretranslate (python314Packages.libretranslate)
- obliteratus
- open-webui
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.crawl4ai
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.crawl4ai
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.unstructured-inference
- ramalama
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
