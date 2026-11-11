From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roadrunner: 3.1.0 -> 2025.1.15
Date: Wed, 11 Nov 2026 12:57:46 +0000
Message-ID: <585824.c6796442491@nixpkgs.nixlore.dev>
In-Reply-To: <585824@nixpkgs.nixlore.dev>
References: <585824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585824#issuecomment-6796442491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585824`
Commit: [`1daed8cdc5323469a066bcf8e3c5bf19314cd22e`](https://github.com/NixOS/nixpkgs/commit/1daed8cdc5323469a066bcf8e3c5bf19314cd22e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1daed8cdc5323469a066bcf8e3c5bf19314cd22e..pull/585824/head))
Merge: [`ebcf970ba73a44704de9e18c7ef23ec6b5018fb3`](https://github.com/NixOS/nixpkgs/commit/ebcf970ba73a44704de9e18c7ef23ec6b5018fb3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43023201230/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cqvpqnl692sprz0mm3nhch9hk79pf78-roadrunner-2025.1.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg37lalcvl7cn2yssv3xknv5zicqjz99-roadrunner-2025.1.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a82ks3fkik73sm2c0fc5z99xja722jfa-roadrunner-2025.1.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roadrunner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roadrunner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- roadrunner
