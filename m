From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.6 -> 1.5.7
Date: Sat, 21 Nov 2026 03:41:02 +0000
Message-ID: <591133.c7056766797@nixpkgs.nixlore.dev>
In-Reply-To: <591133@nixpkgs.nixlore.dev>
References: <591133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591133#issuecomment-7056766797
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 591133`
Commit: [`a07e5273fc57190333ee40947098a07600fdc322`](https://github.com/NixOS/nixpkgs/commit/a07e5273fc57190333ee40947098a07600fdc322) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a07e5273fc57190333ee40947098a07600fdc322..pull/591133/head))
Merge: [`3a16ffa732ea84ece66b7b12ca842e35a4cf5fe1`](https://github.com/NixOS/nixpkgs/commit/3a16ffa732ea84ece66b7b12ca842e35a4cf5fe1)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/44859020865/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9lj7anx7w38pnd3r9dyj9w2j31rnx6gz-apkleaks-2.6.3-dist \
  /nix/store/jhqg4bfbpsr1n2ypjiqyn43av2wid0bx-apkleaks-2.6.3 \
  /nix/store/6yx28p51k9cq3s4gci7j5j5z2kclfca7-jadx-1.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8zxk3rg0b5c9anl4md8d28w10ylpgxpa-jadx-1.5.7 \
  /nix/store/qn9l18albi6qnjmr2j0ighvbbmhy976l-apkleaks-2.6.3-dist \
  /nix/store/215m1rk8f5rjj4z4gm6bxyamrj8d8hki-apkleaks-2.6.3
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- jadx
- apkleaks

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- jadx
- apkleaks

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- apkleaks
- jadx
