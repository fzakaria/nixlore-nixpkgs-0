From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: 0.10.0 -> 0.11.0
Date: Sat, 23 May 2026 05:58:09 +0000
Message-ID: <523251.c4524340527@nixpkgs.nixlore.dev>
In-Reply-To: <523251@nixpkgs.nixlore.dev>
References: <523251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523251#issuecomment-4524340527
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523251`
Commit: [`a2c6ef49743b09af4f58eb42561ea80f21a6cc73`](https://github.com/NixOS/nixpkgs/commit/a2c6ef49743b09af4f58eb42561ea80f21a6cc73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2c6ef49743b09af4f58eb42561ea80f21a6cc73..pull/523251/head))
Merge: [`504e67be54b2daa72eee5efa05cdb7edf90cb7bd`](https://github.com/NixOS/nixpkgs/commit/504e67be54b2daa72eee5efa05cdb7edf90cb7bd)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26324784368

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523251-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4yqy3zdc3wmjwwq03x2k9vi4crx2wxcv-git-branchless-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523251-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b1d7j6dzlixskdrbxlqydiinwcg2ilch-git-branchless-0.11.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523251-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nxcfzca41dq4d8xbcqysja2k0sdmf9fl-git-branchless-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523251-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/70bva1b60pflk5iljk2qf291iyy3pc1a-git-branchless-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-branchless

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-branchless

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-branchless

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-branchless
