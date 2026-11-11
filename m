From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 13.1o -> 13.1p
Date: Wed, 11 Nov 2026 13:44:51 +0000
Message-ID: <585092.c6797486387@nixpkgs.nixlore.dev>
In-Reply-To: <585092@nixpkgs.nixlore.dev>
References: <585092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585092#issuecomment-6797486387
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585092`
Commit: [`dc85a9cb9f173eb498b22205169ff66596937112`](https://github.com/NixOS/nixpkgs/commit/dc85a9cb9f173eb498b22205169ff66596937112) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc85a9cb9f173eb498b22205169ff66596937112..pull/585092/head))
Merge: [`7a602e982302b32daf4a092ff53b67dcfae1e7c9`](https://github.com/NixOS/nixpkgs/commit/7a602e982302b32daf4a092ff53b67dcfae1e7c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43029896576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkv346ra984xpi27mnzksckqyp2s5zn1-hyperrogue-13.1p
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p0a7b7fph4gm1qx7x483pfczs2vfgldb-hyperrogue-13.1p
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50890047j6lbrxxbrplnnpsi48zy98f2-hyperrogue-13.1p
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperrogue

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyperrogue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperrogue
