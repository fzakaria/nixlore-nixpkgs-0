From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rich-cli: 1.8.0 -> 1.8.1
Date: Thu, 14 May 2026 16:13:03 +0000
Message-ID: <520103.c4452452771@nixpkgs.nixlore.dev>
In-Reply-To: <520103@nixpkgs.nixlore.dev>
References: <520103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520103#issuecomment-4452452771
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520103`
Commit: [`0d70e061c56f5585c8e294d6a7619e63c2dc218f`](https://github.com/NixOS/nixpkgs/commit/0d70e061c56f5585c8e294d6a7619e63c2dc218f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d70e061c56f5585c8e294d6a7619e63c2dc218f..pull/520103/head))
Merge: [`94cf84e9dd8d76c4b245b9c756cb443b732a8931`](https://github.com/NixOS/nixpkgs/commit/94cf84e9dd8d76c4b245b9c756cb443b732a8931)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25870807674

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520103-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fwsp5xf591v7q6sm4mwa892h9zasz47s-rich-cli-1.8.1 \
  /nix/store/z5d6bwn9dqdja666ixa1y3wgakn1z6dr-rich-cli-1.8.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520103-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zl7bzszymginn3y3r96w49saj7hhy1fl-rich-cli-1.8.1 \
  /nix/store/31wkdj3asvcxn53qbil99kjq89xkrk43-rich-cli-1.8.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520103-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cph7yj960pv7hfvxk2zh0wym3r1glwyk-rich-cli-1.8.1 \
  /nix/store/4a9lxs2waj9s66189x4i6f1jlc9x12kg-rich-cli-1.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520103-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/75vk4r6cs9xfjxlvx66h6h0blvvi0hmm-rich-cli-1.8.1 \
  /nix/store/pfdymb52ippj0g182r2lwbbkibhsf87v-rich-cli-1.8.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rich-cli
- rich-cli.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rich-cli
- rich-cli.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- rich-cli
- rich-cli.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- rich-cli
- rich-cli.dist
