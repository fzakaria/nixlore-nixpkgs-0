From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prjpeppercorn: 1.13 -> 1.15
Date: Fri, 30 Oct 2026 11:40:01 +0000
Message-ID: <579038.c6521746077@nixpkgs.nixlore.dev>
In-Reply-To: <579038@nixpkgs.nixlore.dev>
References: <579038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579038#issuecomment-6521746077
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579038`
Commit: [`071f13347681d45c1ffe962a873a8d930b978bd1`](https://github.com/NixOS/nixpkgs/commit/071f13347681d45c1ffe962a873a8d930b978bd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/071f13347681d45c1ffe962a873a8d930b978bd1..pull/579038/head))
Merge: [`7d410a8da498ab5f49ea5587c7b5559878653023`](https://github.com/NixOS/nixpkgs/commit/7d410a8da498ab5f49ea5587c7b5559878653023)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41048213010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npshlpv9jjydifgq1qg6f5lii6kbg62f-prjpeppercorn-1.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9hbim3mv59w1z898kkiyby2lsivl458f-prjpeppercorn-1.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml55bk1wyrc6plhnz7z2y04q2dmb0143-prjpeppercorn-1.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prjpeppercorn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prjpeppercorn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prjpeppercorn
