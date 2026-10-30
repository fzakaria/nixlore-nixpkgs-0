From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: 1.14.1 -> 1.14.2
Date: Fri, 30 Oct 2026 05:09:47 +0000
Message-ID: <580791.c6515492516@nixpkgs.nixlore.dev>
In-Reply-To: <580791@nixpkgs.nixlore.dev>
References: <580791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580791#issuecomment-6515492516
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580791`
Commit: [`c6bcfbe5e82966dd0e6e62bba1df150a4c5e23fa`](https://github.com/NixOS/nixpkgs/commit/c6bcfbe5e82966dd0e6e62bba1df150a4c5e23fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6bcfbe5e82966dd0e6e62bba1df150a4c5e23fa..pull/580791/head))
Merge: [`876b1b519a7d1fd05b6ea541eec92290081524e6`](https://github.com/NixOS/nixpkgs/commit/876b1b519a7d1fd05b6ea541eec92290081524e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006404984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46y82s5qfpg95s7mh56zayfjfvy7f7cd-skeema-1.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfmdn3w04xj1j5rj6syqv47j6yxy38rk-skeema-1.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmi67w8rizx02zw49pa7a1263p65x2ax-skeema-1.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- skeema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- skeema

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- skeema
