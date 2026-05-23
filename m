From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cccc: unbreak on GCC 15, 3.1.4 -> 3.2.0
Date: Sat, 23 May 2026 14:13:25 +0000
Message-ID: <523269.c4525617901@nixpkgs.nixlore.dev>
In-Reply-To: <523269@nixpkgs.nixlore.dev>
References: <523269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523269#issuecomment-4525617901
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523269`
Commit: [`d17c07d4cce64fc7b96b01fbf1d2b99935da4a0c`](https://github.com/NixOS/nixpkgs/commit/d17c07d4cce64fc7b96b01fbf1d2b99935da4a0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d17c07d4cce64fc7b96b01fbf1d2b99935da4a0c..pull/523269/head))
Merge: [`90326d8d1f03969a27cdbe58c3f58036c3d69e99`](https://github.com/NixOS/nixpkgs/commit/90326d8d1f03969a27cdbe58c3f58036c3d69e99)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26334784403

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523269-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6qlfj0y4q9hrb0ncpnllvq3gz9gjfl8b-cccc-3.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523269-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rb2w3mp0rjihcf2pykrc3b515ppvqs35-cccc-3.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523269-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gh7qjl9s233nk0kpi65ja9zy1lvg3idq-cccc-3.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523269-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0glvkvmzzhhhxwl0x8k28b68qlmnvcxy-cccc-3.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cccc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cccc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cccc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cccc
