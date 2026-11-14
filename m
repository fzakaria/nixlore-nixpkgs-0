From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raygeo: 1.76.0 -> 1.102.0
Date: Sat, 14 Nov 2026 09:03:37 +0000
Message-ID: <587686.c6874931405@nixpkgs.nixlore.dev>
In-Reply-To: <587686@nixpkgs.nixlore.dev>
References: <587686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587686#issuecomment-6874931405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587686`
Commit: [`2709a128174d8dbc56080c5ec55babd266c1f959`](https://github.com/NixOS/nixpkgs/commit/2709a128174d8dbc56080c5ec55babd266c1f959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2709a128174d8dbc56080c5ec55babd266c1f959..pull/587686/head))
Merge: [`7cdea3103e0283c638bcdfb7a5d875f10031fea9`](https://github.com/NixOS/nixpkgs/commit/7cdea3103e0283c638bcdfb7a5d875f10031fea9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577636042/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxvnhrqgbiy5wv0s7zx6drnjhd9nhx9q-python3.14-raygeo-1.76.0-dist \
  /nix/store/ns2lz9ljz8hprgf714qc1pmhcbki3mql-python3.13-raygeo-1.76.0-dist \
  /nix/store/2z39c8942qzkz5lcg7w4kd52afcxd95r-python3.14-raygeo-1.76.0 \
  /nix/store/1d506rsc19bpxf50jq6m4lk8z9w3pqmn-python3.13-raygeo-1.76.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fna78f13mf5fv7viydw26i50kfbhdwf9-python3.13-raygeo-1.76.0 \
  /nix/store/qziwbjz1yj1m0rffkq7z0mqf9wd9nabl-python3.14-raygeo-1.76.0-dist \
  /nix/store/3r52p8cfndb76yf3li66b75by51fdmdh-python3.14-raygeo-1.76.0 \
  /nix/store/j0jjsxf9w2fw4bnka4mv0sqijqahrcrq-python3.13-raygeo-1.76.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- rayforge

  :white_check_mark: 2 packages built:

- python314Packages.raygeo
- python313Packages.raygeo

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rayforge

  :white_check_mark: 2 packages built:

- python314Packages.raygeo
- python313Packages.raygeo

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.raygeo
- python314Packages.raygeo
