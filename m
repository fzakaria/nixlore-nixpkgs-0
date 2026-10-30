From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.7.29 -> 3.8.0
Date: Fri, 30 Oct 2026 11:46:52 +0000
Message-ID: <578963.c6521885889@nixpkgs.nixlore.dev>
In-Reply-To: <578963@nixpkgs.nixlore.dev>
References: <578963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578963#issuecomment-6521885889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578963`
Commit: [`b9b361c520d4f0155d63161d920656c1da9a2e81`](https://github.com/NixOS/nixpkgs/commit/b9b361c520d4f0155d63161d920656c1da9a2e81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9b361c520d4f0155d63161d920656c1da9a2e81..pull/578963/head))
Merge: [`8a61a3de1b034709f210702233241c5cfa27f6c1`](https://github.com/NixOS/nixpkgs/commit/8a61a3de1b034709f210702233241c5cfa27f6c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41049448151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwjj7hy6n6mkb7kc5pbn2yxagrw3j74x-VASSAL-3.7.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqjr8fcxfc7hp03cbvv9bfw433qilbd1-VASSAL-3.7.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vassal
