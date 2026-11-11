From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: 0.0.81 -> 0.0.82
Date: Wed, 11 Nov 2026 10:22:12 +0000
Message-ID: <586651.c6793274621@nixpkgs.nixlore.dev>
In-Reply-To: <586651@nixpkgs.nixlore.dev>
References: <586651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586651#issuecomment-6793274621
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586651`
Commit: [`8b09c5b440760166322697f0bffaaddc2be0992b`](https://github.com/NixOS/nixpkgs/commit/8b09c5b440760166322697f0bffaaddc2be0992b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b09c5b440760166322697f0bffaaddc2be0992b..pull/586651/head))
Merge: [`8270aa922a3e80152f7edacee746ca155d0f6ec9`](https://github.com/NixOS/nixpkgs/commit/8270aa922a3e80152f7edacee746ca155d0f6ec9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002207234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/alzqwajkbhc6wpjq89h68d43g5ac2r76-sandbox-runtime-0.0.82
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxn56cw0mrl2jrlgn4fp668a7hb6cxkc-sandbox-runtime-0.0.82
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/48lm1zjrcb938dr0cf1fsd6vmp1704nc-sandbox-runtime-0.0.82
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sandbox-runtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sandbox-runtime

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sandbox-runtime
