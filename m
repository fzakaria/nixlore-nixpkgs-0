From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 3.3.19 -> 3.3.20
Date: Fri, 20 Nov 2026 17:05:49 +0000
Message-ID: <590882.c7045633253@nixpkgs.nixlore.dev>
In-Reply-To: <590882@nixpkgs.nixlore.dev>
References: <590882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590882#issuecomment-7045633253
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 590882`
Commit: [`4c9af68f768c03e864dc52b6b4559e5179829111`](https://github.com/NixOS/nixpkgs/commit/4c9af68f768c03e864dc52b6b4559e5179829111) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c9af68f768c03e864dc52b6b4559e5179829111..pull/590882/head))
Merge: [`e5708af7a520e0a043d9d320aafec88db744b765`](https://github.com/NixOS/nixpkgs/commit/e5708af7a520e0a043d9d320aafec88db744b765)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44778418374/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/dcmy3zgzw7var9dxk5zqjq0i8wsva1sg-etherpad-lite-3.3.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/gviqgnliav3pfn2kal6j8qlp9q2q43jh-etherpad-lite-3.3.20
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
