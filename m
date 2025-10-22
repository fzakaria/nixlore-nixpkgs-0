From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: 2.0.2 -> 2.0.4
Date: Wed, 22 Oct 2025 22:47:54 +0000
Message-ID: <454697.c3434445924@nixpkgs.nixlore.dev>
In-Reply-To: <454697@nixpkgs.nixlore.dev>
References: <454697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454697#issuecomment-3434445924
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454697`
Commit: [`a6d5d6ba57fb8ff1b91147a8e4d26c09a2393bb8`](https://github.com/NixOS/nixpkgs/commit/a6d5d6ba57fb8ff1b91147a8e4d26c09a2393bb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6d5d6ba57fb8ff1b91147a8e4d26c09a2393bb8..pull/454697/head))
Merge: [`ea3003c06348e8f88f8487a4d07bf4030cf0fdb7`](https://github.com/NixOS/nixpkgs/commit/ea3003c06348e8f88f8487a4d07bf4030cf0fdb7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18731579069

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454697-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qyn8lmqhbg0zlggbxcyw9h1bzis2w12x-hyfetch-2.0.4 \
  /nix/store/76w7ialsq729nr2jdvizkzdi10nh20hm-hyfetch-2.0.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454697-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7c40a6caghiij1f7xyclfkps6dqdxh0j-hyfetch-2.0.4 \
  /nix/store/3pr64gvwnf9ls456m94d1ijczgbw2fcg-hyfetch-2.0.4-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454697-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3l4zj9i19ijjll99yg0jsw6v5ly1wgaf-hyfetch-2.0.4 \
  /nix/store/ijawbxw49yyhic3nhm7viasw55nvc3xz-hyfetch-2.0.4-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454697-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rpvhs29y2ghxl1497xxiqgq46x0qv27n-hyfetch-2.0.4 \
  /nix/store/m54yzvvl672f17slzvk6jsxng9d6zdvr-hyfetch-2.0.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man
