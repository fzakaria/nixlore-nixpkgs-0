From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.3 -> 1.5.5
Date: Sat, 14 Mar 2026 06:00:06 +0000
Message-ID: <499518.c4059674397@nixpkgs.nixlore.dev>
In-Reply-To: <499518@nixpkgs.nixlore.dev>
References: <499518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499518#issuecomment-4059674397
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499518`
Commit: [`7da33373e247643d0f55574c914d442850481030`](https://github.com/NixOS/nixpkgs/commit/7da33373e247643d0f55574c914d442850481030) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7da33373e247643d0f55574c914d442850481030..pull/499518/head))
Merge: [`a75b361dfece5f55fc3c7f72d1dbdc5f53066d70`](https://github.com/NixOS/nixpkgs/commit/a75b361dfece5f55fc3c7f72d1dbdc5f53066d70)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/23081127880

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/j6s37hfdsyksn3kvaiz5i0295i89ly4l-apkleaks-2.6.3 \
  /nix/store/pm8wbmr70w748whxsgjwfxp6v39pw8fn-apkleaks-2.6.3-dist \
  /nix/store/byw3kqlcvrq04ir5w2lb6a42q5b1bc68-jadx-1.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hgcsmqvwxx6ynasyjf6khs7hn0i2aamy-apkleaks-2.6.3 \
  /nix/store/mhgbwin28v4hv3i8cpsmi6ckbnr7c9p5-apkleaks-2.6.3-dist \
  /nix/store/8qh5bd1haz0ngb3jc5s9q9z56qvhnclc-jadx-1.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499518-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/2chhx3pngva6j5bkjv0y1ajw22wjn488-apkleaks-2.6.3 \
  /nix/store/sfhbf9qpq5vz3nwvbsvv2jcj76ssizp3-apkleaks-2.6.3-dist \
  /nix/store/p000g4mx9x8vqj9m8lnmk179phsz80nc-jadx-1.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `x86_64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx
