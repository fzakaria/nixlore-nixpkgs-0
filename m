From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudachi-rs: 0.6.10 -> 0.6.11
Date: Sun, 21 Jun 2026 20:34:40 +0000
Message-ID: <534019.c4763213957@nixpkgs.nixlore.dev>
In-Reply-To: <534019@nixpkgs.nixlore.dev>
References: <534019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534019#issuecomment-4763213957
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534019`
Commit: [`6617de4fb8d2123bead5760e69174837da2198eb`](https://github.com/NixOS/nixpkgs/commit/6617de4fb8d2123bead5760e69174837da2198eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6617de4fb8d2123bead5760e69174837da2198eb..pull/534019/head))
Merge: [`dd5bf2f50a9ca3712274db8c7610524d2856c776`](https://github.com/NixOS/nixpkgs/commit/dd5bf2f50a9ca3712274db8c7610524d2856c776)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27916436203

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534019-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kfh1s1cv02c5z3fajbaqjy1j7dhpa81n-python3.13-sudachipy-0.6.11 \
  /nix/store/spz87r9j1pwxm0gjf7pa0bnlaz7xfkpa-python3.13-sudachipy-0.6.11-dist \
  /nix/store/wsgcf3bcxssvpl67xc8p4wgx1miy4bqx-sudachi-rs-0.6.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534019-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4byhggnfx78wgndx6ipk29dh7q31xjkh-python3.13-sudachipy-0.6.11 \
  /nix/store/svw9i5qh9kkk5lhqhqs71snk574y4ggw-python3.13-sudachipy-0.6.11-dist \
  /nix/store/71wzkyr3rf8ywi5hxbs81k2qmdas25j8-sudachi-rs-0.6.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534019-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r3g5fn5j5kb3iyig2x4b4k5lvd3j0q22-python3.13-sudachipy-0.6.11 \
  /nix/store/36drh4yyknc4q7mjm07p0krd5z95ak2l-python3.13-sudachipy-0.6.11-dist \
  /nix/store/80ig64fcxfkfnwkcn8jccdc8n2jmlplm-sudachi-rs-0.6.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534019-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k4yahzrnnzxwvk5ygfp7axcvsch680sa-python3.13-sudachipy-0.6.11 \
  /nix/store/sqhfvkgha3vmd0jkhh0p4vbc1552bpml-python3.13-sudachipy-0.6.11-dist \
  /nix/store/b8wgrcbc48170lrxbdx6c1pdqr0mvl51-sudachi-rs-0.6.11
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sudachipy
- sudachi-rs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sudachipy
- sudachi-rs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.sudachipy
- sudachi-rs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.sudachipy
- sudachi-rs
