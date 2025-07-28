From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chromadb: disable flaky tests
Date: Mon, 28 Jul 2025 16:42:40 +0000
Message-ID: <427892.c3128098622@nixpkgs.nixlore.dev>
In-Reply-To: <427892@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892#issuecomment-3128098622
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427892`
Commit: `241d34f5111b0807e583f3af17ed27c2ddca521f`

---
### `aarch64-darwin`

  :x: 18 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist

  :white_check_mark: 15 packages built:

- open-webui
- open-webui.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
