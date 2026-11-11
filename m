From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 3.3.16 -> 3.3.17
Date: Wed, 11 Nov 2026 18:17:03 +0000
Message-ID: <586830.c6803756333@nixpkgs.nixlore.dev>
In-Reply-To: <586830@nixpkgs.nixlore.dev>
References: <586830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586830#issuecomment-6803756333
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586830`
Commit: [`efb021a142f0bf2c015087f4d7b7ed45d09aa09c`](https://github.com/NixOS/nixpkgs/commit/efb021a142f0bf2c015087f4d7b7ed45d09aa09c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efb021a142f0bf2c015087f4d7b7ed45d09aa09c..pull/586830/head))
Merge: [`315f43b8cdb86daf0107d1d9aad3da774bbd8acf`](https://github.com/NixOS/nixpkgs/commit/315f43b8cdb86daf0107d1d9aad3da774bbd8acf)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43074707861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/xrbdfz9mf2y8sbqgd20bckq1v2bf158c-etherpad-lite-3.3.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hv0ih9ny5q3gw14kykircnaj29fhnd6b-etherpad-lite-3.3.17
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- etherpad-lite

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- etherpad-lite

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- etherpad-lite
