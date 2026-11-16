From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.13.0-1.26519.8 -> 5.14.0-1.26561.8
Date: Mon, 16 Nov 2026 22:25:20 +0000
Message-ID: <589040.c6931225072@nixpkgs.nixlore.dev>
In-Reply-To: <589040@nixpkgs.nixlore.dev>
References: <589040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589040#issuecomment-6931225072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589040`
Commit: [`d6a06220b7e52a95f11be45b6b87d6d2d1bb59fe`](https://github.com/NixOS/nixpkgs/commit/d6a06220b7e52a95f11be45b6b87d6d2d1bb59fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6a06220b7e52a95f11be45b6b87d6d2d1bb59fe..pull/589040/head))
Merge: [`28e8d818692456241c960a4c6478e4e3a75ec37f`](https://github.com/NixOS/nixpkgs/commit/28e8d818692456241c960a4c6478e4e3a75ec37f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43967725501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8dpwh7an6n4grd9y6akvmvd2h2vymk8-roslyn-ls-5.14.0-1.26561.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58m3nf7dppfv2s7jd7f6f8xy2ygmrk38-roslyn-ls-5.14.0-1.26561.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roslyn-ls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roslyn-ls

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- roslyn-ls
