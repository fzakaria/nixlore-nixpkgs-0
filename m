From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.22.1 -> 1.22.2
Date: Mon, 20 Apr 2026 06:01:26 +0000
Message-ID: <510945.c4278235751@nixpkgs.nixlore.dev>
In-Reply-To: <510945@nixpkgs.nixlore.dev>
References: <510945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510945#issuecomment-4278235751
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510945`
Commit: [`b8c962487e3cfa50fb07f1360af331354e4c2700`](https://github.com/NixOS/nixpkgs/commit/b8c962487e3cfa50fb07f1360af331354e4c2700) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8c962487e3cfa50fb07f1360af331354e4c2700..pull/510945/head))
Merge: [`8347804d020590534a262f0645fd25baa342f1d6`](https://github.com/NixOS/nixpkgs/commit/8347804d020590534a262f0645fd25baa342f1d6)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24650619419

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510945-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/szky68vrkr63gzm52y4krskkivaqrii5-nvfetcher-0.8.0.0 \
  /nix/store/76v1bkw1xwvy45sanzflbyxai8cwxcdr-nvfetcher-0.8.0.0-doc \
  /nix/store/v3yyxjjcqfkl7g727i06zk2r0ky0ad0x-nix-prefetch-docker \
  /nix/store/mkylq3gyahrhbwhscsfwrdgp6k0kl68x-nvfetcher-0.8.0.0 \
  /nix/store/kq9rdr1ayjwb03mlha39c2x7r81vr70w-ostree-rs-ext-0.10.6 \
  /nix/store/5fhvi0q6hv2bk156qgcflzy1kg733wqd-skopeo-1.22.2 \
  /nix/store/3qk5b8pxas14q3amksf0glh3cdjgbx6z-skopeo-1.22.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510945-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/d2pcm0ig9y8f5c3kmbkj1lhxmv7rsscq-nvfetcher-0.8.0.0 \
  /nix/store/r9jaqqacmyl5x3kygrn3z1z9lh2vwgxv-nvfetcher-0.8.0.0-doc \
  /nix/store/ycyak58l99jxmmgxm84qmlxnsgmi44iz-nix-prefetch-docker \
  /nix/store/6y5k21xi5wdjqw3svnm7dmsbsyxrgqkc-nvfetcher-0.8.0.0 \
  /nix/store/zr5vmnq6y619vsrgjli2av03hm4jyg3p-ostree-rs-ext-0.10.6 \
  /nix/store/2xvhpsr7358x8rrivbpid79k58178kfl-skopeo-1.22.2 \
  /nix/store/r29mml9n7fix3sqn1z8llfyavyi5xvp9-skopeo-1.22.2-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510945-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hrq3y5hniy9whz4fw1r18paq3w4a8wab-nvfetcher-0.8.0.0 \
  /nix/store/ryps8wpk37mc9q44m469y75y2430w1zq-nvfetcher-0.8.0.0-doc \
  /nix/store/0x49hhc7nzq8a1hkykg4yxszxbkmyhmv-nix-prefetch-docker \
  /nix/store/yw08vx4rwp6xxv73pc1sbi4x2kikzca8-nvfetcher-0.8.0.0 \
  /nix/store/b1ipl4md9vy940i3p8qdsqqjmf8qsdci-skopeo-1.22.2 \
  /nix/store/4qn7bzh9p9lbs9sc1bp6gpq1m4bxishg-skopeo-1.22.2-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510945-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bandwaqnwj8ii8sx3msyjpiayzlx0kpr-nvfetcher-0.8.0.0 \
  /nix/store/4gyl8vdbm2qxkgjlx03i481axzp70f4p-nvfetcher-0.8.0.0-doc \
  /nix/store/a5nli2f9zryw0y6wmldksp54c3rsk4ds-nix-prefetch-docker \
  /nix/store/lmpf80nnhh1cwwygxjn2iq9ig87qszxz-nvfetcher-0.8.0.0 \
  /nix/store/398s0wjiw5rm70fazxn1p9d6c6w8phma-skopeo-1.22.2 \
  /nix/store/9vlq1j2ldgw8d6izz05znz28k024g50m-skopeo-1.22.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nix-prefetch-docker
- nvfetcher
- ostree-rs-ext
- skopeo
- skopeo.man

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nix-prefetch-docker
- nvfetcher
- ostree-rs-ext
- skopeo
- skopeo.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nix-prefetch-docker
- nvfetcher
- skopeo
- skopeo.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nix-prefetch-docker
- nvfetcher
- skopeo
- skopeo.man
