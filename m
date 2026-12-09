From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compressed-tensors: skip tests failing with cudaSupport
Date: Wed, 09 Dec 2026 12:47:31 +0000
Message-ID: <599810.c7551481430@nixpkgs.nixlore.dev>
In-Reply-To: <599810@nixpkgs.nixlore.dev>
References: <599810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599810#issuecomment-7551481430
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599810 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `ddde975c55768c4fbc195f5f9dd7b0c0b5dba3a7`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python314Packages.torchrl
- python313Packages.torchrl

  ✅ 2 packages built:

- python314Packages.compressed-tensors
- python313Packages.compressed-tensors
