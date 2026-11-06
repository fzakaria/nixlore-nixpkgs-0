From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: 2.14.0 -> 2.15.1
Date: Fri, 06 Nov 2026 01:47:36 +0000
Message-ID: <583788.c6674639889@nixpkgs.nixlore.dev>
In-Reply-To: <583788@nixpkgs.nixlore.dev>
References: <583788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583788#issuecomment-6674639889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583788`
Commit: [`0cf21231236adc37bfc2e3073b8a79877a8aa189`](https://github.com/NixOS/nixpkgs/commit/0cf21231236adc37bfc2e3073b8a79877a8aa189) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cf21231236adc37bfc2e3073b8a79877a8aa189..pull/583788/head))
Merge: [`6aa068c94d8285c86b19dace6e97d21618d52cd0`](https://github.com/NixOS/nixpkgs/commit/6aa068c94d8285c86b19dace6e97d21618d52cd0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140588663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j24i9r7bhkzgplrkyh2pvcyccfrsymhk-python3.14-pyscf-2.15.0-dist \
  /nix/store/3fzbz92lanrz9mi9pgmd5c7acn3vvkk0-python3.14-dftd3-1.6.0-dist \
  /nix/store/ws673djmzi0ypiddgxhdcs0xlwrjjnsl-python3.14-pyscf-2.15.0 \
  /nix/store/57i18m0773jx1v8k8j0kqmn3ah9caqj2-python3.14-dftd3-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lw8fab311x2bp6ap3rlxq9lz5xm6wwv9-python3.14-pyscf-2.15.0-dist \
  /nix/store/k354gnnbb3zk8vclz1l59hxli46x5iym-python3.13-pyscf-2.15.0 \
  /nix/store/rhcapp5ka078407sf8v35m2dp9355xwp-python3.13-pyscf-2.15.0-dist \
  /nix/store/m4g2k6k51cyvj99qckm9zjwv7ppv8g2c-python3.14-pyscf-2.15.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyscf
- python313Packages.simple-dftd3

  :white_check_mark: 2 packages built:

- python314Packages.pyscf
- python314Packages.simple-dftd3

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.pyscf
- python313Packages.pyscf
- python314Packages.simple-dftd3
- python313Packages.simple-dftd3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyscf
- python314Packages.pyscf
