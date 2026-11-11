From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 7.28.0 -> 7.30.0
Date: Wed, 11 Nov 2026 10:59:18 +0000
Message-ID: <586505.c6794010135@nixpkgs.nixlore.dev>
In-Reply-To: <586505@nixpkgs.nixlore.dev>
References: <586505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586505#issuecomment-6794010135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586505`
Commit: [`b198243e178d52ae6b1709abd69d6d823897de84`](https://github.com/NixOS/nixpkgs/commit/b198243e178d52ae6b1709abd69d6d823897de84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b198243e178d52ae6b1709abd69d6d823897de84..pull/586505/head))
Merge: [`ad376d9db4dc7187756a437fd1699095e75f1371`](https://github.com/NixOS/nixpkgs/commit/ad376d9db4dc7187756a437fd1699095e75f1371)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007766863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ph3ip4psc0hsz04c371lmjw89gclpjhb-pmd-7.29.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cqz5f9ak8r8ss5ji23nxkc8ica9dkq9-pmd-7.29.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g6a97zwnrhhclmrq5avr3yd9bfzhklzl-pmd-7.29.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pmd
