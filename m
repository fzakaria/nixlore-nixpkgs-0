From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-node-parser-docling: 0.4.2 -> 0.6.0
Date: Tue, 17 Nov 2026 08:20:20 +0000
Message-ID: <561706.c6942663171@nixpkgs.nixlore.dev>
In-Reply-To: <561706@nixpkgs.nixlore.dev>
References: <561706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561706#issuecomment-6942663171
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 561706`
Commit: [`6980009b48c8e4e6ce7fb475c2af31afa8eee537`](https://github.com/NixOS/nixpkgs/commit/6980009b48c8e4e6ce7fb475c2af31afa8eee537) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6980009b48c8e4e6ce7fb475c2af31afa8eee537..pull/561706/head))
Merge: [`ff3bfb897aea1b6703318fc17f61ac85a5f38010`](https://github.com/NixOS/nixpkgs/commit/ff3bfb897aea1b6703318fc17f61ac85a5f38010)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44037379848/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x2iin2g50br07k4bqk0szrkmb2ri2xp-python3.14-llama-index-node-parser-docling-0.6.0 \
  /nix/store/9w83z7cchryqscpygyb3k4hby6zbx7pg-python3.14-llama-index-node-parser-docling-0.6.0-dist \
  /nix/store/snskj7adah34mj3rr6mgpg3c0dcxjr7p-python3.13-llama-index-node-parser-docling-0.6.0 \
  /nix/store/n0dvy1ldpjksdz6hx3gdzykbyac6bl93-python3.13-llama-index-node-parser-docling-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax369fl3r02fvj0dla954n47zf6lwkva-python3.13-llama-index-node-parser-docling-0.6.0 \
  /nix/store/bw7s8g0ssb2ixf4qflwf9g4zdrlrjsa1-python3.14-llama-index-node-parser-docling-0.6.0-dist \
  /nix/store/5dh0ikvn8h06nba7hvskyb5asdsjcx8i-python3.13-llama-index-node-parser-docling-0.6.0-dist \
  /nix/store/qs58b5bw2d5aclk5g762krlsg2cicakj-python3.14-llama-index-node-parser-docling-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh65jkjp83avdmisyix77p47bx1v1dml-python3.13-llama-index-node-parser-docling-0.6.0 \
  /nix/store/ypn4bf7jk2izry9nxi7aqc0934b507kc-python3.13-llama-index-node-parser-docling-0.6.0-dist \
  /nix/store/4hlfiawxls2yb550fqf18ahz9sbjwsf3-python3.14-llama-index-node-parser-docling-0.6.0 \
  /nix/store/a9g5mwfhrbiy43g9k7hv3gndkf3ixiqc-python3.14-llama-index-node-parser-docling-0.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-node-parser-docling

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-node-parser-docling
