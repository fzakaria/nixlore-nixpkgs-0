From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 1.3.6 -> 1.3.8
Date: Tue, 03 Nov 2026 06:33:14 +0000
Message-ID: <581830.c6597109453@nixpkgs.nixlore.dev>
In-Reply-To: <581830@nixpkgs.nixlore.dev>
References: <581830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581830#issuecomment-6597109453
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581830`
Commit: [`3a97efd7fd3d42e74857157adff9bead93965111`](https://github.com/NixOS/nixpkgs/commit/3a97efd7fd3d42e74857157adff9bead93965111) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a97efd7fd3d42e74857157adff9bead93965111..pull/581830/head))
Merge: [`b03af744c133508eebcfb1b4fe53f5ff86d67019`](https://github.com/NixOS/nixpkgs/commit/b03af744c133508eebcfb1b4fe53f5ff86d67019)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41581855904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0a3i4lmpnx2nppbr2x045vlid769bhn-fittrackee-1.3.8 \
  /nix/store/6c2cnn34qm7w3067qcjkvz6419qag8q8-fittrackee-1.3.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v818wnaqihzq1rj50645pgyvw14a41f-fittrackee-1.3.8 \
  /nix/store/87mf412d7da6s4df4jz0n128k9h95x77-fittrackee-1.3.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fittrackee

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fittrackee
