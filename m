From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: enable structuredAttrs
Date: Sat, 10 Oct 2026 00:27:56 +0000
Message-ID: <572287.c6091610310@nixpkgs.nixlore.dev>
In-Reply-To: <572287@nixpkgs.nixlore.dev>
References: <572287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572287#issuecomment-6091610310
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 572287`
Commit: [`e315ef120490c51b4581f88a3c9b79543ca899df`](https://github.com/NixOS/nixpkgs/commit/e315ef120490c51b4581f88a3c9b79543ca899df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e315ef120490c51b4581f88a3c9b79543ca899df..pull/572287/head))
Merge: [`1d9b3fbf39956f4c7bf27b2ffcfb1e72a751d85b`](https://github.com/NixOS/nixpkgs/commit/1d9b3fbf39956f4c7bf27b2ffcfb1e72a751d85b)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/38007407469/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/skphadq2bba06yqqkdrf95v6wl8nhxv5-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/wczrj3kwmbmsyi84qaxw4r9fywdv0prp-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/agjgz4lnkcmkhkm5ff8ypvyzpawsg75m-serpl-0.3.10 \
  /nix/store/9vryxx7qlq9mky5rpkff4pknlawm4nq5-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/j4pfjl5fr98hlzdvsljqhdl1zns7dkg1-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/qfrqnn68bimadmdywgkvgyc3zd4hc4d4-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/wb213nl4id1fd73rmh8bwh53bhci6mq8-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/xf6aq118k0a9wbr8i9c44f868qf0fchb-ast-grep-0.45.3 \
  /nix/store/vfyd05nfgc8ynbjd0v5m5jad2m09yzcf-lua5.4-grug-far.nvim-1.6.78-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/kl5b0asfc7a63mga0q7smhqwzddipfhx-serpl-0.3.10 \
  /nix/store/vy8l2aj9knz3n9gipb9qzyzhrzi16s3z-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/bcgmjy7jkxm95bnn3z40aclp9vj0xiz6-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/sd4n438nqrwqjfmby3p7zb77cpsb149b-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/6hw9c1yjkkc98vd12z8ahxxvgnsbz482-ast-grep-0.45.3 \
  /nix/store/zrs361ssgyl7hdrympm5iy55iw0wxs5m-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/xfs27f6wmr610sg4hfj19lmwqpzwdx26-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/xlx4yhd8pqrpgnhbq6zsrcpmj9awya3v-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/q8ri8dpqn6j36fvi6z0virb5pjwjwk25-lua5.3-grug-far.nvim-1.6.78-1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/czkfaxiz2i5mvl1xb5v5j3rhkzh73hs8-ast-grep-0.45.3 \
  /nix/store/cb0szfbcrbb2f33smzi1h49hfl8s56xy-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/ickkcpn4fxwxsiyfd2wkhb1a7jzm2vj5-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/qhgab3dlggv1rjjp4w5xpwp11vi69py5-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/yp1z7fb0vmh8dmmn3xshiws45z543vmc-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/bzg4ci2lbj16rp68jfw3c4sjx78h8w02-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/7rq2m9gpz5g2rjm2izrydkrdy6k8qc9m-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/71qzwrfynlm2mlg7sdzm5ixx39hw9qz7-serpl-0.3.10 \
  /nix/store/835bzxz8if9zmryvqzkqahb3vq800zmc-luajit2.1-grug-far.nvim-1.6.78-1
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- ast-grep
- lua53Packages.grug-far-nvim
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- serpl
- lua54Packages.grug-far-nvim
- vimPlugins.grug-far-nvim
- lua51Packages.grug-far-nvim

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- ast-grep
- lua53Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- serpl
- lua51Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- vimPlugins.grug-far-nvim

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- ast-grep
- lua51Packages.grug-far-nvim
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- serpl
- vimPlugins.grug-far-nvim
