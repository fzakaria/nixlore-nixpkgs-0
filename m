From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dep-logic: 0.7.2 -> 0.8.1
Date: Fri, 20 Nov 2026 20:45:40 +0000
Message-ID: <590874.c7050209685@nixpkgs.nixlore.dev>
In-Reply-To: <590874@nixpkgs.nixlore.dev>
References: <590874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590874#issuecomment-7050209685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590874`
Commit: [`3d7d3c7ff375376b2278c60a897a8c731abd43e5`](https://github.com/NixOS/nixpkgs/commit/3d7d3c7ff375376b2278c60a897a8c731abd43e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d7d3c7ff375376b2278c60a897a8c731abd43e5..pull/590874/head))
Merge: [`f1b1ac38805e903adc7c3a109764f7c1554c5492`](https://github.com/NixOS/nixpkgs/commit/f1b1ac38805e903adc7c3a109764f7c1554c5492)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812902282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q659yhh5advyhhm0c04lgqpcmch917fz-python3.14-dep-logic-0.8.0 \
  /nix/store/3mn6682zn8fdgbchm3gl8n3w4pja785g-python3.13-dep-logic-0.8.0-dist \
  /nix/store/jbn7v3cckadb5qq7jy49m8mapq1cvx5w-pdm-2.27.0 \
  /nix/store/6bhn7fal0bq1a71b5rar41r5mxxglar2-pdm-2.27.0-dist \
  /nix/store/4b8fs42xwi0zv2fjsqcijy3k7pn0jdkp-python3.13-dep-logic-0.8.0 \
  /nix/store/pcsgwr1rhl95rpj71akphk735l8xha3a-python3.14-dep-logic-0.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li0g4r2na1qc8vd1yfra42k8x8df9wly-python3.13-dep-logic-0.8.0-dist \
  /nix/store/5p3ymk9jr6aqq54zq3k19q1qala4s6h1-python3.14-dep-logic-0.8.0 \
  /nix/store/lp5sjb7l3vz7jjb0ng7hyj06z4x9df23-python3.13-dep-logic-0.8.0 \
  /nix/store/h3g07h2f0z7ia5iwxpa3z58dv3d1mxr2-pdm-2.27.0-dist \
  /nix/store/0dmi7hysjk2p38c16a761l8qkyx7y2jk-pdm-2.27.0 \
  /nix/store/sr1krl5njdj9v9fwh771kmwlr3668jwn-python3.14-dep-logic-0.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpk7k8116a817xra46dm0z7ggj71i5vd-pdm-2.27.0-dist \
  /nix/store/g4nzv7yiamfygbf8r4gng7l72clk7w8w-python3.13-dep-logic-0.8.0-dist \
  /nix/store/w2pj445pm0azbfnhp6wcgrkm7d31jjip-python3.14-dep-logic-0.8.0-dist \
  /nix/store/7gjlnzbxfqy5bzzrs76a7892a9dkayh7-python3.13-dep-logic-0.8.0 \
  /nix/store/9rrcif3qahljlhjk0hm1jziqwc1aahsm-pdm-2.27.0 \
  /nix/store/48nwyhp6m9np8q5r5pkijpg57f7wcyfv-python3.14-dep-logic-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.dep-logic
- python314Packages.dep-logic
- pdm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.dep-logic
- python313Packages.dep-logic
- pdm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- pdm
- python313Packages.dep-logic
- python314Packages.dep-logic
