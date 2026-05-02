From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;`
Date: Sat, 02 May 2026 22:39:19 +0000
Message-ID: <515980.c4364873702@nixpkgs.nixlore.dev>
In-Reply-To: <515980@nixpkgs.nixlore.dev>
References: <515980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515980#issuecomment-4364873702
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515980`
Commit: [`e1812ab0c62beccedcdf95fb513a64a3a114d3ba`](https://github.com/NixOS/nixpkgs/commit/e1812ab0c62beccedcdf95fb513a64a3a114d3ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1812ab0c62beccedcdf95fb513a64a3a114d3ba..pull/515980/head))
Merge: [`272bd00996fc23160d721b579262f2615a8d94ce`](https://github.com/NixOS/nixpkgs/commit/272bd00996fc23160d721b579262f2615a8d94ce)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25263527430

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515980-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4xvjsx856762s6pwzwyi19r6yjj0a3iq-neuron-8.2.7 \
  /nix/store/7zv4gywhvvnr60mgy5ximp64jc6c65lv-neuron-8.2.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515980-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z7z9134kklcxk0mz31jd6vwyf12pqafq-neuron-8.2.7 \
  /nix/store/4nc5zl8wzplyypx7ykzsjnr4fqpdnd99-neuron-8.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- neuron
- neuron-mpi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- neuron
- neuron-mpi
