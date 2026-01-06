From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtach: cleanup
Date: Tue, 06 Jan 2026 06:40:36 +0000
Message-ID: <477356.c3713337812@nixpkgs.nixlore.dev>
In-Reply-To: <477356@nixpkgs.nixlore.dev>
References: <477356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477356#issuecomment-3713337812
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477356`
Commit: [`f90ed369c6d9cffc8195b68d7cd25b86e944dadb`](https://github.com/NixOS/nixpkgs/commit/f90ed369c6d9cffc8195b68d7cd25b86e944dadb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f90ed369c6d9cffc8195b68d7cd25b86e944dadb..pull/477356/head))
Merge: [`2aee10bf3c5b603967a517947db36f4df0460152`](https://github.com/NixOS/nixpkgs/commit/2aee10bf3c5b603967a517947db36f4df0460152)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20739725487

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477356-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01ylrj8mv5scin6kmiva6x9d7ylgcmwy-aerc-0.21.0 \
  /nix/store/1c2j5xvkbq3qya4nl3mh5m8a633m428q-afew-3.0.1 \
  /nix/store/5xfi77isy8w9kpkbjq4ay15mxn0ywmih-afew-3.0.1-dist \
  /nix/store/1kvknjb53j2jd2gi6rj381mh38413xbb-afew-3.0.1-doc \
  /nix/store/a1aacdf2dqqg4j8xjdal1m9q7ixb4p07-afew-3.0.1-man \
  /nix/store/j7mqhr1gdji90dj016f53kcdwf7b3i5c-alot-0.11 \
  /nix/store/cybjjak3jl0yfv4wnysal1ncg56bjl1w-alot-0.11-dist \
  /nix/store/nqf63y1agqh25lf7y3vjgf7y3zjb7zc9-astroid-0.17 \
  /nix/store/xaqm7vqgwy7lqldkd2mak1nw1szy8mlh-dtach-0.9 \
  /nix/store/1zalcyvdxi1jn4lhqqg558dydgw67456-notmuch-0.3.2 \
  /nix/store/6yk8k75mpkflkli2vdl9m7nbd750gk69-notmuch-0.3.2-doc \
  /nix/store/ckmdlfjaf7m060y00wy7z98f3zzlh1gy-lieer-1.6 \
  /nix/store/wv01dbnp40lzalhm5397nvg2hxlvsbb1-lieer-1.6-dist \
  /nix/store/f9yizsj0n93a3k4392v6mjy04a8096iw-meli-0.8.13 \
  /nix/store/p1zqhpsjjmawzmykwa6hyi5q1v8hjvkr-muchsync-7 \
  /nix/store/khxd9rj73q1j2d3flzy5m90apl7ibhjm-mujmap-0.2.0 \
  /nix/store/v8dklsn5wyxqp606wr24fgl3s5qj3546-neomutt-20250905 \
  /nix/store/x16j2pi2kvwv9n3dn4shi7ga6ihnkb7w-notifymuch-0.1 \
  /nix/store/cbwk3a2avslmgf6fv8bczqfpcpsavxa8-notifymuch-0.1-dist \
  /nix/store/54y9b8nmr97m84l3mis526g6901656n2-notmuch-addrlookup-10 \
  /nix/store/rcc1iakijshq4q2qj0ls3vqsrgkxnp0c-notmuch-mailmover-0.7.1 \
  /nix/store/6jncmblay5mb06c12l647arwamlfxim1-notmuch-0.39 \
  /nix/store/5lhbaj6y87gj23c5a8d4qq9qplzn8wi8-notmuch-0.39-bindingconfig \
  /nix/store/lgvlp5wvdbaqz6sbp243w4y3ijfp14qf-notmuch-0.39-emacs \
  /nix/store/7i2fc0hcxxkdk061wga4f5ph8dbwhn6v-notmuch-0.39-info \
  /nix/store/1wmv6xfmi2n3cp2fbazvxmphk5rvkk5w-notmuch-0.39-man \
  /nix/store/al19dzfqh3h4kpisldr09m203ynv3pwl-notmuch-0.39-vim \
  /nix/store/fbqzqmbsi1ydnyfaw0n35h8ws5g5y1gy-python3.13-notmuch-0.39 \
  /nix/store/zc415dzgkw1sj4r580mm5rwwfg7pmib8-python3.13-notmuch-0.39-dist \
  /nix/store/q09mz3wxb3pjf08wbw455s3xc31rpgbl-python3.13-notmuch2-0.39 \
  /nix/store/vfmhkdyz82pa7n650j04g94ay07xj8pn-python3.13-notmuch2-0.39-dist \
  /nix/store/qvp9vxk3hq41c0ncn1hzqczy1izsvr5f-python3.14-notmuch-0.39 \
  /nix/store/p5wzjbl5jsm4rgi0z0v2xbiq0z43v4ib-python3.14-notmuch-0.39-dist \
  /nix/store/xcb858smlszajnbllvwsl3sizv4cllkn-python3.14-notmuch2-0.39 \
  /nix/store/iv7qfa5ii9gf9vcfama7a9ifip9zacw0-python3.14-notmuch2-0.39-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477356-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1pa2skr9i2kdm94jlvr5kwxrdh5ba2k-aerc-0.21.0 \
  /nix/store/x1iznycd977jx0q3rbk2gyfh7jnx4ks4-afew-3.0.1 \
  /nix/store/lxyb1n6px9pxlpq5v9an11bsdikg87fs-afew-3.0.1-dist \
  /nix/store/k3c4h3m4a1m3s4360a6ibgkljn5s73kv-afew-3.0.1-doc \
  /nix/store/pbn4lj5axs4i3b4jrqmdmbsjjfbj4w3d-afew-3.0.1-man \
  /nix/store/y9k27293jkpr8ag1c04gk291m1zchv6b-alot-0.11 \
  /nix/store/zcrs8d3xs0nd8am2pa1qvwcjxf4ihkp0-alot-0.11-dist \
  /nix/store/446i53812pylhfw5k57i6l5pjm8vxm7r-astroid-0.17 \
  /nix/store/hknxmpgdiqx0h2bgnbx1y5zxk1y46m76-dtach-0.9 \
  /nix/store/ny86dhj9nhyfb22rjn9c9mpjx1qnjrs1-notmuch-0.3.2 \
  /nix/store/3x43lw9jv7w2km2kb9fa6hf8bzb6hw2f-notmuch-0.3.2-doc \
  /nix/store/1iclxqzjsdc7377yvbd0g5ppq6i50dr1-lieer-1.6 \
  /nix/store/8c5rrqwa14v9sq9nf453xvi6miyf5mhc-lieer-1.6-dist \
  /nix/store/4jm1vccl1kxkvknph6k04w4w7nxg3fcw-meli-0.8.13 \
  /nix/store/vm0k0zi1sx0gjfqkh9kgn19zqb4j9y1z-muchsync-7 \
  /nix/store/mxws73k3z8igkkrcsvydh65p5s19nw1m-mujmap-0.2.0 \
  /nix/store/bcg4is7czfk7gsym3g5s4dzwnw65y4x2-neomutt-20250905 \
  /nix/store/2dscsmv43xa5w1087japc4km248gfqy1-notifymuch-0.1 \
  /nix/store/q1gr6xy5xk80w2v52k2vk6dw2900gwhj-notifymuch-0.1-dist \
  /nix/store/9x77sfiv8x7rc5pcn4zsq6ssds7b8zaf-notmuch-0.39 \
  /nix/store/gw78h3r6zkkh0arhs9gjf805xmq2na5r-notmuch-addrlookup-10 \
  /nix/store/5wbgjmj2xd9qx8kvjv86zp4qls5lrg1b-notmuch-mailmover-0.7.1 \
  /nix/store/ydjhbrilk03hdacvavs1aqvsj36mfwad-notmuch-0.39-bindingconfig \
  /nix/store/5md3x7gxbdvajq9knrc1d5yby4qr00g0-notmuch-0.39-emacs \
  /nix/store/jx5ppwcq3d26rdf4n586cfv2a5mjbkz3-notmuch-0.39-info \
  /nix/store/wi8222wfhi8hpd95hj6a70nmk1b0dzk4-notmuch-0.39-man \
  /nix/store/1a05cy018srsph95fbmwfvxrbwx3dwqx-notmuch-0.39-vim \
  /nix/store/z6x8dv0wajjwq5dyc18q64ap5byx6mln-python3.13-notmuch-0.39 \
  /nix/store/iqwz4ipbfvzmhbwqfvqp78s4622ip553-python3.13-notmuch-0.39-dist \
  /nix/store/ij8d1g3jw34pk2ipjqzbsjvvvcv3ff45-python3.13-notmuch2-0.39 \
  /nix/store/x9zc2qah5whs8n3p03b7xpny0jlgz4fa-python3.13-notmuch2-0.39-dist \
  /nix/store/khvzr0mwqy48dxgl6h3gp5mdpf2pvvp1-python3.14-notmuch-0.39 \
  /nix/store/dx0mlin2ign2r76xmzyh2w541nj712bh-python3.14-notmuch-0.39-dist \
  /nix/store/va1sz86zjnpvwmkp5kc42plb88v17gd5-python3.14-notmuch2-0.39 \
  /nix/store/cnbcl4p2rw8yd0ss0q5jsriwnj976s4c-python3.14-notmuch2-0.39-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477356-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xf44bpxzbznwk1vjq7q601dzq815jf36-dtach-0.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477356-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69yi61qy5kvgmccxd38max0dkdzwrjx2-dtach-0.9
```
---
### `x86_64-linux`

  :white_check_mark: 35 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- alot
- alot.dist
- astroid
- dtach
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- meli
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist

---
### `aarch64-linux`

  :white_check_mark: 35 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- alot
- alot.dist
- astroid
- dtach
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- meli
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtach

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtach
