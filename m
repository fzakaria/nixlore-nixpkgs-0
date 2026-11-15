From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtop: 0.10.5 -> 0.11.3
Date: Sun, 15 Nov 2026 00:34:50 +0000
Message-ID: <587998.c6886680041@nixpkgs.nixlore.dev>
In-Reply-To: <587998@nixpkgs.nixlore.dev>
References: <587998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587998#issuecomment-6886680041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587998`
Commit: [`68fb4ef28bdfd472c9f2a22432e8f27f064d34c4`](https://github.com/NixOS/nixpkgs/commit/68fb4ef28bdfd472c9f2a22432e8f27f064d34c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68fb4ef28bdfd472c9f2a22432e8f27f064d34c4..pull/587998/head))
Merge: [`bed6a2b1b0205bb165012473ad53c70020f271fb`](https://github.com/NixOS/nixpkgs/commit/bed6a2b1b0205bb165012473ad53c70020f271fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43657686997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w2jhp9i1wqxpinwnfd31j1kmjh49apg-dtop-0.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7ls503160191i76jz561mdsj051jl88-dtop-0.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfgvg61himkapy21nws6jiv176c42n95-dtop-0.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtop
