From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 19555 -> 19613
Date: Tue, 18 Aug 2026 15:39:52 +0000
Message-ID: <553964.c5330530443@nixpkgs.nixlore.dev>
In-Reply-To: <553964@nixpkgs.nixlore.dev>
References: <553964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553964#issuecomment-5330530443
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553964`
Commit: [`84fe96f4539c0f21b107ec0d0106fe3e9c809e65`](https://github.com/NixOS/nixpkgs/commit/84fe96f4539c0f21b107ec0d0106fe3e9c809e65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84fe96f4539c0f21b107ec0d0106fe3e9c809e65..pull/553964/head))
Merge: [`4cb01bec55e69b43f7c82d952836ecaada563f11`](https://github.com/NixOS/nixpkgs/commit/4cb01bec55e69b43f7c82d952836ecaada563f11)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/32153273233/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/mgm0x8s5ciwfilaam0ai80x5fzd0ijsq-josm-19613
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/8fydh5gjn31anasyrvxdf845m54pbfw8-josm-19613
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3c10wynwdmsnjb91kcz35aifngfxdy4f-josm-19613
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- josm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- josm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- josm
