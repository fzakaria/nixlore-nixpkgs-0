From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add-determinism: 0.7.2 -> 0.7.3
Date: Thu, 14 May 2026 17:43:31 +0000
Message-ID: <520157.c4453216190@nixpkgs.nixlore.dev>
In-Reply-To: <520157@nixpkgs.nixlore.dev>
References: <520157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520157#issuecomment-4453216190
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520157`
Commit: [`c1ec84cd51847c64f8a2dfff5d7919148fe6edf4`](https://github.com/NixOS/nixpkgs/commit/c1ec84cd51847c64f8a2dfff5d7919148fe6edf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1ec84cd51847c64f8a2dfff5d7919148fe6edf4..pull/520157/head))
Merge: [`0664be1a65ed9e5aacdc237f45b97637332a657e`](https://github.com/NixOS/nixpkgs/commit/0664be1a65ed9e5aacdc237f45b97637332a657e)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25875286266

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520157-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/77s340jl6wmkx5mziwp3x4lci5x7y3a1-add-determinism-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520157-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wxr0fdc5rfgwd3byp2c4avghcdl84bs8-add-determinism-0.7.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520157-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3zh0131dfxjg0ziyjsb6mqxz3i0w5m4p-add-determinism-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520157-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6bbg61m3d35iizcaawpfay81as5ms82h-add-determinism-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- add-determinism

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- add-determinism

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- add-determinism

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- add-determinism
