From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compressed-tensors: cleanup, skip failing test on aarch64-linux with cudaSupport
Date: Wed, 09 Dec 2026 18:44:24 +0000
Message-ID: <599921.c7562010295@nixpkgs.nixlore.dev>
In-Reply-To: <599921@nixpkgs.nixlore.dev>
References: <599921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599921#issuecomment-7562010295
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599921 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "12.1a" ]; }'`
Commit: `9feafd4723c0ae2edfcf5ae17596fa16c38d077b`

---
### `aarch64-linux`

  ⏩ 5 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve

  ✅ 2 packages built:

- python314Packages.compressed-tensors
- python313Packages.compressed-tensors
