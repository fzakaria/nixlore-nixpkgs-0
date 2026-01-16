From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Fri, 16 Jan 2026 17:22:46 +0000
Message-ID: <478934.c3761049583@nixpkgs.nixlore.dev>
In-Reply-To: <478934@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#issuecomment-3761049583
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478934`
Commit: [`660fab09e5e50d4252216c9c12c278d22e0b0653`](https://github.com/NixOS/nixpkgs/commit/660fab09e5e50d4252216c9c12c278d22e0b0653) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/660fab09e5e50d4252216c9c12c278d22e0b0653..pull/478934/head))
Merge: [`b2e3f4d516010a8c46ca06972ce902868d6d1a1f`](https://github.com/NixOS/nixpkgs/commit/b2e3f4d516010a8c46ca06972ce902868d6d1a1f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/21074485832

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478934-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/kqgrhvy669l39p9hwzlbf2417vx5p4cl-better-adb-sync-1.4.0 \
  /nix/store/n1rsy8jrawwzq33wc36dcnv5bjn3pbbm-better-adb-sync-1.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478934-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/0pdxar5rgfc1cc1v4waj12cmh55jv4wz-better-adb-sync-1.4.0 \
  /nix/store/khi7lsxlwpagbgiqswgb1h0y6831af0d-better-adb-sync-1.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478934-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/lkn3yw4ay3vxcars435n0siacy1kxa8r-better-adb-sync-1.4.0 \
  /nix/store/s4dhc917pbf243czig868lcjrq9cs1db-better-adb-sync-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478934-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5rxyxy7z2rcx9xf26wvk3i1yg1l72mbv-better-adb-sync-1.4.0 \
  /nix/store/h6mwq21jw6j069ka0472sl1ppvi1cbsw-better-adb-sync-1.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- better-adb-sync
- better-adb-sync.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- better-adb-sync
- better-adb-sync.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- better-adb-sync
- better-adb-sync.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- better-adb-sync
- better-adb-sync.dist
