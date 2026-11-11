From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplebluez: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 11:25:16 +0000
Message-ID: <585099.c6794536639@nixpkgs.nixlore.dev>
In-Reply-To: <585099@nixpkgs.nixlore.dev>
References: <585099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585099#issuecomment-6794536639
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585099`
Commit: [`1c76e2aa16008fdbbf80f1268f2353f8709ba027`](https://github.com/NixOS/nixpkgs/commit/1c76e2aa16008fdbbf80f1268f2353f8709ba027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c76e2aa16008fdbbf80f1268f2353f8709ba027..pull/585099/head))
Merge: [`359dcc7058ab7dd801e318b06c9783ad24736714`](https://github.com/NixOS/nixpkgs/commit/359dcc7058ab7dd801e318b06c9783ad24736714)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011410861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6phmz9l8rcqdp10gmik6xb5xk0hsd2l-simplebluez-1.4.0 \
  /nix/store/kkm32z9gw8by8x267fv1x78i3a32rsqn-simplebluez-1.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j59cg91mi84czyw6nadazb71mp3phk5-simplebluez-1.4.0 \
  /nix/store/qpwrvzwsq045h72xn5s9fii3qmz2r74x-simplebluez-1.4.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplebluez
