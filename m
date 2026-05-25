From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mystmd: 1.9.0 -> 1.9.1
Date: Mon, 25 May 2026 10:40:40 +0000
Message-ID: <523946.c4533612320@nixpkgs.nixlore.dev>
In-Reply-To: <523946@nixpkgs.nixlore.dev>
References: <523946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523946#issuecomment-4533612320
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523946`
Commit: [`3eb2a1b52a0c415ae4c0c933670fe32ae416e9b4`](https://github.com/NixOS/nixpkgs/commit/3eb2a1b52a0c415ae4c0c933670fe32ae416e9b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eb2a1b52a0c415ae4c0c933670fe32ae416e9b4..pull/523946/head))
Merge: [`2d491c958c6660562d3e31521d6d750c5c12410c`](https://github.com/NixOS/nixpkgs/commit/2d491c958c6660562d3e31521d6d750c5c12410c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26395896628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523946-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4x1vrv5phcwfd62v6ngcmr0whgra0wzr-mystmd-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523946-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s3a9kyb2xyais8lzqc2hrgcycc058g77-mystmd-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523946-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0xbzza0mi8b6rvjj5rfxdsdz8pb5xmli-mystmd-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd
