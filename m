From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: 3.9.0.88839 -> 3.9.1.89198
Date: Fri, 06 Nov 2026 01:43:19 +0000
Message-ID: <583624.c6674576534@nixpkgs.nixlore.dev>
In-Reply-To: <583624@nixpkgs.nixlore.dev>
References: <583624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583624#issuecomment-6674576534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583624`
Commit: [`1ae6841213e2ad0b3366836dc9fb12ee51a7ff02`](https://github.com/NixOS/nixpkgs/commit/1ae6841213e2ad0b3366836dc9fb12ee51a7ff02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ae6841213e2ad0b3366836dc9fb12ee51a7ff02..pull/583624/head))
Merge: [`91e48bd104479f50f137e7d24f542e422c52f9d5`](https://github.com/NixOS/nixpkgs/commit/91e48bd104479f50f137e7d24f542e422c52f9d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144984213/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35idglx7mkkrm0mfvyhykzpk14y22sa0-jetbrains-toolbox-3.9.1.89198
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swwrlz5x4yb663awn4989r6anmxi3ir6-jetbrains-toolbox-3.9.1.89198
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80q5rfvda15c51jlwncyj99p7y8ixwnc-jetbrains-toolbox-3.9.1.89198
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jetbrains-toolbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jetbrains-toolbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jetbrains-toolbox
