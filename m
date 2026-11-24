From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-rules-cachyos: 0-unstable-2026-09-08 -> 0-unstable-2026-11-22
Date: Tue, 24 Nov 2026 20:39:58 +0000
Message-ID: <592481.c7143892367@nixpkgs.nixlore.dev>
In-Reply-To: <592481@nixpkgs.nixlore.dev>
References: <592481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592481#issuecomment-7143892367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592481`
Commit: [`e7c2b1cbbb8a26ccce753855562a37f5b1e28ccd`](https://github.com/NixOS/nixpkgs/commit/e7c2b1cbbb8a26ccce753855562a37f5b1e28ccd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7c2b1cbbb8a26ccce753855562a37f5b1e28ccd..pull/592481/head))
Merge: [`c4401a2398b113114c03ae433f1169e169f95697`](https://github.com/NixOS/nixpkgs/commit/c4401a2398b113114c03ae433f1169e169f95697)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45482867179/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rs181wdx7x1j0yrnjii7gwqvbingy0y-ananicy-rules-cachyos-0-unstable-2026-11-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g033i6jk3sc8m5ygilwl6by9gfdwhdcm-ananicy-rules-cachyos-0-unstable-2026-11-22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ananicy-rules-cachyos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ananicy-rules-cachyos
