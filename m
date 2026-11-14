From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debos: 1.1.7 -> 1.1.8
Date: Sat, 14 Nov 2026 22:42:49 +0000
Message-ID: <588056.c6885357438@nixpkgs.nixlore.dev>
In-Reply-To: <588056@nixpkgs.nixlore.dev>
References: <588056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588056#issuecomment-6885357438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588056`
Commit: [`8033d022a0afea4bc10813e0cb8faf6401d21b0d`](https://github.com/NixOS/nixpkgs/commit/8033d022a0afea4bc10813e0cb8faf6401d21b0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8033d022a0afea4bc10813e0cb8faf6401d21b0d..pull/588056/head))
Merge: [`e60a11f8f9262081ee3bf4b8d4ecea5d753b650d`](https://github.com/NixOS/nixpkgs/commit/e60a11f8f9262081ee3bf4b8d4ecea5d753b650d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649227719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdy0jw1967hc2jdhb6vsh5fc8qnqi89s-debos-1.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5qrjrjq0yia6wf8jf8rwfxsvhsvs5ih-debos-1.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- debos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- debos
