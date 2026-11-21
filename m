From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.6 -> 1.5.7
Date: Sat, 21 Nov 2026 05:46:21 +0000
Message-ID: <591133.c7058153252@nixpkgs.nixlore.dev>
In-Reply-To: <591133@nixpkgs.nixlore.dev>
References: <591133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591133#issuecomment-7058153252
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 591133`
Commit: [`a07e5273fc57190333ee40947098a07600fdc322`](https://github.com/NixOS/nixpkgs/commit/a07e5273fc57190333ee40947098a07600fdc322) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a07e5273fc57190333ee40947098a07600fdc322..pull/591133/head))
Merge: [`3a16ffa732ea84ece66b7b12ca842e35a4cf5fe1`](https://github.com/NixOS/nixpkgs/commit/3a16ffa732ea84ece66b7b12ca842e35a4cf5fe1)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/44871727725/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4rg2azqjz1iqqbw8jcvhcdgqpn41bgsw-jadx-1.5.7 \
  /nix/store/ajncilck4dvlz1d8sw88safbjdghsvzd-apkleaks-2.6.3-dist \
  /nix/store/bn7ahdavm9ihy6k67sfm4xvhd1sj0xsi-apkleaks-2.6.3
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- apkleaks
- jadx
