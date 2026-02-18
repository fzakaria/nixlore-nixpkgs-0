From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.4.1 -> 1.5.0
Date: Wed, 18 Feb 2026 08:00:20 +0000
Message-ID: <491172.r3818320752@nixpkgs.nixlore.dev>
In-Reply-To: <491172@nixpkgs.nixlore.dev>
References: <491172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491172#pullrequestreview-3818320752
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#491172](https://github.com/NixOS/nixpkgs/pull/491172)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491172`
Commit: [`92e500db5e3b245333d1f92b2e19f62f19fe3649`](https://github.com/NixOS/nixpkgs/commit/92e500db5e3b245333d1f92b2e19f62f19fe3649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92e500db5e3b245333d1f92b2e19f62f19fe3649..pull/491172/head))
Merge: [`84a359adb3ae214a8f8225aca037880304fc2a15`](https://github.com/NixOS/nixpkgs/commit/84a359adb3ae214a8f8225aca037880304fc2a15)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22115061169

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- open-webui
- open-webui.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- open-webui
- open-webui.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

---

x86_64-darwin error
```
python3.13-onnxruntime> Check whether the following modules can be imported: onnxruntime
error: Cannot build '/nix/store/bsq7aw1a2w1ljjqn4j9zf2s4769ij1g5-python3.13-chromadb-1.5.0.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/cyiiin7fh7ha8h9qc87w8drvm8lfigdi-python3.13-chromadb-1.5.0
         /nix/store/vf0dz5c8jfl96lj1nz0ljnfca3rxv532-python3.13-chromadb-1.5.0-dist
```
