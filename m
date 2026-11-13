From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm: 6.19.4 -> 6.20.0
Date: Fri, 13 Nov 2026 08:02:04 +0000
Message-ID: <587330.c6847498706@nixpkgs.nixlore.dev>
In-Reply-To: <587330@nixpkgs.nixlore.dev>
References: <587330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587330#issuecomment-6847498706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587330`
Commit: [`a602ee96b2f8a3e6ff1df0c68a9e6599076f269d`](https://github.com/NixOS/nixpkgs/commit/a602ee96b2f8a3e6ff1df0c68a9e6599076f269d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a602ee96b2f8a3e6ff1df0c68a9e6599076f269d..pull/587330/head))
Merge: [`575399786805755f985e67f0220ed76ecd78b380`](https://github.com/NixOS/nixpkgs/commit/575399786805755f985e67f0220ed76ecd78b380)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43388839563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yiy0h79kwk70w105ar1bbird6qrrqz5g-civicrm-core-6.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4r0gip6ksjgsdva1w5nvk4mf08hs3ks-civicrm-core-6.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9lfbjndvk58qhilnwcc57ki4yfria05-civicrm-core-6.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- civicrm
