From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ersatztv: 26.11.3 -> 26.12.0
Date: Mon, 16 Nov 2026 22:56:08 +0000
Message-ID: <588916.c6931872231@nixpkgs.nixlore.dev>
In-Reply-To: <588916@nixpkgs.nixlore.dev>
References: <588916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588916#issuecomment-6931872231
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588916`
Commit: [`9eff82c33a251209368a0ba466b5f8fa74ba233c`](https://github.com/NixOS/nixpkgs/commit/9eff82c33a251209368a0ba466b5f8fa74ba233c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9eff82c33a251209368a0ba466b5f8fa74ba233c..pull/588916/head))
Merge: [`96f4be63de13a94c6ede1aab6ece07733d65f4d2`](https://github.com/NixOS/nixpkgs/commit/96f4be63de13a94c6ede1aab6ece07733d65f4d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43973136442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwc9c6z8k28gkwbg0pawb25w8zsflfx4-ersatztv-26.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dj7byc7zkc3w958b7rfx34wy00gffkjj-ersatztv-26.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ersatztv
