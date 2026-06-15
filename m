From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legitify: unbreak build
Date: Mon, 15 Jun 2026 20:13:22 +0000
Message-ID: <532075.c4712040063@nixpkgs.nixlore.dev>
In-Reply-To: <532075@nixpkgs.nixlore.dev>
References: <532075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532075#issuecomment-4712040063
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532075`
Commit: [`62d203b03d229f4ee1d01edbbcfbdc155628f9e0`](https://github.com/NixOS/nixpkgs/commit/62d203b03d229f4ee1d01edbbcfbdc155628f9e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62d203b03d229f4ee1d01edbbcfbdc155628f9e0..pull/532075/head))
Merge: [`9f1997fc180bdfed7848388ae7bb0a726e652894`](https://github.com/NixOS/nixpkgs/commit/9f1997fc180bdfed7848388ae7bb0a726e652894)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27572806885

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532075-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/75h5h9xqzjjb62ga9fmaxwnd4iq00h90-legitify-1.0.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532075-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bhjxnjw698jqzv000mrqai6d8ihbb5kg-legitify-1.0.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532075-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zzy5whq0qqz64sxb7r5vxfn8gp0vq4gv-legitify-1.0.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532075-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zgspfx577ri3lawxsr95fl84969fcnc3-legitify-1.0.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- legitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- legitify

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- legitify

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- legitify
