From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.mediastreamer2: add libsm to propagatedBuildInputs
Date: Sun, 28 Jun 2026 18:36:49 +0000
Message-ID: <536307.c4827025941@nixpkgs.nixlore.dev>
In-Reply-To: <536307@nixpkgs.nixlore.dev>
References: <536307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536307#issuecomment-4827025941
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5e4f6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5e4f6ed142684ca58a7fa4d07ce43cba72c340e))

Command: `nixpkgs-review pr 536307`
Commit: [`93263c0068f20064b9bf8f980f2e5b5fd32f1535`](https://github.com/NixOS/nixpkgs/commit/93263c0068f20064b9bf8f980f2e5b5fd32f1535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93263c0068f20064b9bf8f980f2e5b5fd32f1535..pull/536307/head))
Merge: [`1c7e811a90c6e14ec75cecf968da3045374ad19a`](https://github.com/NixOS/nixpkgs/commit/1c7e811a90c6e14ec75cecf968da3045374ad19a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28331550432/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ybqagsb2yr62m27xc0lk7czhdlkpahiq-msopenh264-5.4.85 \
  /nix/store/bgwh6ffl3q6acwwsf0f4i4b99xr8jcd6-msilbc-2.1.2 \
  /nix/store/3jr0q3h44yczzmdii2jg45fw4y2dln4s-liblinphone-5.4.85 \
  /nix/store/zzgl3bqgfr9407f21sp0bar8z29i4jpj-mediastreamer2-5.4.85 \
  /nix/store/a7lix94qjcvnc6d12xydhgxybx8hqwrk-linphone-desktop-6.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5c1qg4cmv6m10y23cgbzj30z335gymyn-liblinphone-5.4.85 \
  /nix/store/0dd2pxgfv5qlxjznnjfldq9yr03dd636-mediastreamer2-5.4.85 \
  /nix/store/lr5qcf1f1jmpy3idjhf7zad6m8mmwvkp-linphone-desktop-6.1.0 \
  /nix/store/prvz2brkc40iawr5zxc75aqws1faw3f2-msilbc-2.1.2 \
  /nix/store/pndn35p3np7jh8zksnzq1x9akh6mq9bs-msopenh264-5.4.85
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- msilbc

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- msilbc
