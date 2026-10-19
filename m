From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Mon, 19 Oct 2026 22:41:04 +0000
Message-ID: <555353.c6278951373@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6278951373
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 555353`
Commit: [`1fa76782cc33f1241ffa5257f992c91c8ae3def7`](https://github.com/NixOS/nixpkgs/commit/1fa76782cc33f1241ffa5257f992c91c8ae3def7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1fa76782cc33f1241ffa5257f992c91c8ae3def7..pull/555353/head))
Merge: [`9a90a0c5afe31a8cd5bfe5f3cb8c4cd78e86cf3b`](https://github.com/NixOS/nixpkgs/commit/9a90a0c5afe31a8cd5bfe5f3cb8c4cd78e86cf3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39335028870/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4qqpympfs3nhpcbbn6i6ca6svwd8c13-directxtex-may2026 \
  /nix/store/62vsbh4yzqsc84faq6gdaiwxan8wrhj1-spirv-reflect-1.4.363.0 \
  /nix/store/kr6h8jy4i1miq3hgnyfnzdxb9scpwxdc-gpupad-4.5.1 \
  /nix/store/c43s3im7ba09m75anrk7d131xrvzx9aj-directxmath-jun2026
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lhjhx9s0lg2clili68smvh5rqm173fr-gpupad-4.5.1 \
  /nix/store/2phn9786ag4jd7ki7p8vd3yh6ra13i0y-spirv-reflect-1.4.363.0 \
  /nix/store/7na0l81ib1xp5cclmz8yf5fypj8mhf12-directxmath-jun2026 \
  /nix/store/x9z6lkih4gb7bw2zvfrv81dri56pqbbs-directxtex-may2026
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc5xbp9argg0x6rdn5vhgf3nf2422bjg-directxmath-jun2026 \
  /nix/store/ajpgaf6dc24jv5y72nvshc8v3wlfqjfv-spirv-reflect-1.4.363.0 \
  /nix/store/ha0y180hyb7d0rmp1w51rg9rdcrx7wz5-directxtex-may2026
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- directxtex
- spirv-reflect
- gpupad

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- directxtex
- spirv-reflect
- gpupad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- directxmath
- directxtex
- spirv-reflect
