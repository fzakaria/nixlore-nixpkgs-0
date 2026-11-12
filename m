From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whistle: 2.10.13 -> 2.10.14
Date: Thu, 12 Nov 2026 19:48:31 +0000
Message-ID: <586687.c6834214268@nixpkgs.nixlore.dev>
In-Reply-To: <586687@nixpkgs.nixlore.dev>
References: <586687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586687#issuecomment-6834214268
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586687`
Commit: [`d069171ec5209a09a61a75b61c22b08cc4f1e017`](https://github.com/NixOS/nixpkgs/commit/d069171ec5209a09a61a75b61c22b08cc4f1e017) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d069171ec5209a09a61a75b61c22b08cc4f1e017..pull/586687/head))
Merge: [`bb461f92bd0d3eeb509bba9eed6d220fbec5b1e3`](https://github.com/NixOS/nixpkgs/commit/bb461f92bd0d3eeb509bba9eed6d220fbec5b1e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43292044083/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1sm6fkdjra2mifk0xlg65y8cm3yq9ndv-whistle-2.10.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0gkxzpzvh4gnxj4731xk7zlf6r08bvp-whistle-2.10.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lmjys558axizyc25y0pxfhw5i3pakip-whistle-2.10.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- whistle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- whistle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- whistle
