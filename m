From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: Add `cuda_nvcc` to buildDeps if building with cuda.
Date: Sat, 08 Nov 2025 12:14:13 +0000
Message-ID: <459164.c3506493336@nixpkgs.nixlore.dev>
In-Reply-To: <459164@nixpkgs.nixlore.dev>
References: <459164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459164#issuecomment-3506493336
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459164 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package ucx`
Commit: `83cb192d8ff248930dc5666067403f9c9ee1d80d`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ucx
- ucx.dev (ucx.dev.dev, ucx.dev.doc)
- ucx.doc (ucx.doc.dev, ucx.doc.doc)
