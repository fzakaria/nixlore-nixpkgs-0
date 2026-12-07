From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktorch-CudaHashMap: build with CUDA
Date: Mon, 07 Dec 2026 23:09:00 +0000
Message-ID: <598994.c7499047352@nixpkgs.nixlore.dev>
In-Reply-To: <598994@nixpkgs.nixlore.dev>
References: <598994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598994#issuecomment-7499047352
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598994`
Commit: `9cad42d56a3d0f448f65b1075d725b48a1a48dae`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- haskellPackages.hasktorch-CudaHashMap

Without `cudaSupport` the package is marked broken, as intended. The build with `pkgsCuda` and the GPU runs are described in the PR.
