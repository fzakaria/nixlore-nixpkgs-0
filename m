From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: disable removeStubsFromRunpathHook to fix import when cudaSupport is enabled
Date: Sun, 07 Dec 2025 14:23:56 +0000
Message-ID: <468659.c3622210618@nixpkgs.nixlore.dev>
In-Reply-To: <468659@nixpkgs.nixlore.dev>
References: <468659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468659#issuecomment-3622210618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468659 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `c8cb3ca5f3d163e32fd3de4c3dc7574a79cfddb6`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- nixpkgs-manual
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- nixpkgs-manual
- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
