From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Sun, 14 Jun 2026 14:59:24 +0000
Message-ID: <524173.c4702116343@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4702116343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524173 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `ab310f36484fb5b6dc5f43f41b5b718bf7b4e387`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- sqlite-vss

  :white_check_mark: 15 packages built:

- colmap (colmapWithCuda)
- faiss (faissWithCuda)
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- whisperx (python313Packages.whisperx)
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.whisperx
- turingdb
- whisper-ctranslate2
