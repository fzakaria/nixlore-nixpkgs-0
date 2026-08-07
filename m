From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlinfo: select *nix vs. darwin test appropriately
Date: Fri, 07 Aug 2026 21:13:45 +0000
Message-ID: <546760.c5222056895@nixpkgs.nixlore.dev>
In-Reply-To: <546760@nixpkgs.nixlore.dev>
References: <546760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546760#issuecomment-5222056895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546760`
Commit: `47e0278a5bd75447c7507a4346c6d5e1dd0d8ffd`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- open-webui
- paperless-ngx
- phonemizer
- python313Packages.daft
- python313Packages.dlinfo
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.daft
- python314Packages.dlinfo
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.sentence-transformers
- python314Packages.txtai
- tests.config-nix-unit
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- open-webui
- paperless-ngx
- phonemizer
- python313Packages.daft
- python313Packages.dlinfo
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.daft
- python314Packages.dlinfo
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.sentence-transformers
- python314Packages.txtai
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- tests.config-nix-unit

  :white_check_mark: 25 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- phonemizer
- python313Packages.dlinfo
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.sentence-transformers
- python314Packages.dlinfo
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.sentence-transformers
- vectorcode
- vimPlugins.vectorcode-nvim

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
