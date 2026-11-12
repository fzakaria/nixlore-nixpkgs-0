From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phrase-cli: 2.68.0 -> 2.71.0
Date: Thu, 12 Nov 2026 16:16:29 +0000
Message-ID: <587058.c6829118306@nixpkgs.nixlore.dev>
In-Reply-To: <587058@nixpkgs.nixlore.dev>
References: <587058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587058#issuecomment-6829118306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587058`
Commit: [`bb83e27626fc7bbdd25da48aeb3b638d0906cbb1`](https://github.com/NixOS/nixpkgs/commit/bb83e27626fc7bbdd25da48aeb3b638d0906cbb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb83e27626fc7bbdd25da48aeb3b638d0906cbb1..pull/587058/head))
Merge: [`f231ab02bba27b0d62b5fce70018d51ff9d6c380`](https://github.com/NixOS/nixpkgs/commit/f231ab02bba27b0d62b5fce70018d51ff9d6c380)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43251411863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4ik1j8a5ylmbhcf2pbh2b6lgdqfv455-phrase-cli-2.71.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vphrsjqc0cgcg3c7f9galx3v4g0wb13m-phrase-cli-2.71.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- phrase-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- phrase-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- phrase-cli
