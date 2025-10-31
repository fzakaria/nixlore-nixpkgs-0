From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: replace `systemd` with `systemdLibs`
Date: Fri, 31 Oct 2025 05:16:50 +0000
Message-ID: <457157.c3471374654@nixpkgs.nixlore.dev>
In-Reply-To: <457157@nixpkgs.nixlore.dev>
References: <457157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457157#issuecomment-3471374654
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457157`
Commit: [`03a0f04ca7ccc2e46997670db9ded2fe32fc4331`](https://github.com/NixOS/nixpkgs/commit/03a0f04ca7ccc2e46997670db9ded2fe32fc4331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03a0f04ca7ccc2e46997670db9ded2fe32fc4331..pull/457157/head))
Merge: [`0c5daf9b5a2d741ed088dd513287d3dc28df5c49`](https://github.com/NixOS/nixpkgs/commit/0c5daf9b5a2d741ed088dd513287d3dc28df5c49)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18963274541

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457157-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/nl385wmr6hf5bc4njiqh5ba5l79j2kd6-airgeddon-11.52 \
  /nix/store/sqjq3lnblx6d893rcx90xgjgabg86jd4-arsenal-1.2.7 \
  /nix/store/73r4cnznkb3pl3fgh98q4qzwa75l2saf-arsenal-1.2.7-dist \
  /nix/store/qqymwxlihnk0b921s1k7faxlzrchx3v8-byobu-6.13 \
  /nix/store/xkpsh1lwnha6mhyvk16c6hs4r3g3jyap-clerk-0-unstable-2024-02-20 \
  /nix/store/9h1xcry7g8y5xnrdan07vzyw8pibjjwr-germinal-26 \
  /nix/store/l596qvknixx38l0cxzrqp2hglbiw8bl4-hollywood-1.22 \
  /nix/store/d0bl0a9qa2lsk7rvp0xh1wp9kglvv4pc-hostmux-1.4.1 \
  /nix/store/z1qch4djc6k76vzmdzj6sp9cxypi35fs-overmind-2.5.1 \
  /nix/store/yl85zqhnywp9a7rbkhvvs4a3hj6m2lia-python3.12-libtmux-0.46.2 \
  /nix/store/b89ab098n5a4kb6wrrkc751b2m2daknj-python3.12-libtmux-0.46.2-dist \
  /nix/store/9fmbh8s8vzv8rmjqz0r2hn617imzia39-python3.12-presenterm-export-0.2.7 \
  /nix/store/7dlbibsvl58f196zsf7qyw0b71map14s-python3.12-presenterm-export-0.2.7-dist \
  /nix/store/8m6zdyz4vijc6aqgm1lzyrphlhbqy10v-python3.13-libtmux-0.46.2 \
  /nix/store/ga68mwaqq26pai5kc2np5b9a11g8asix-python3.13-libtmux-0.46.2-dist \
  /nix/store/720b5qw0rajkrddh02aci5k2d5650vzb-python3.13-presenterm-export-0.2.7 \
  /nix/store/i5kw36nijx0wxbg15ajb3xlmbv0pq3sn-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/a8pidz48h2crrrrl5a0qa6b3ynf0ax50-tmpi-0-unstable-2022-02-22 \
  /nix/store/ywmrpc4676imq94khcrhaif4j65yqjb2-tmux-cssh-unstable-2015-10-15 \
  /nix/store/r55k7xr3vsll00ghx173q0d74h2a8l4y-tmux-3.5a \
  /nix/store/q151xd0mm73r41dak1x2d3klsbqhk52v-tmux-3.5a-man \
  /nix/store/gssvicgrgypghg8nir08jbjdvcjfwqr8-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/5yz7g9b9n0fibgpy70is329kwqrzjz3x-tmuxp-1.55.0 \
  /nix/store/4as6fvgd954m63rnk9r39mlnyiinblg5-tmuxp-1.55.0-dist \
  /nix/store/3wyc3j8ij1d81l7y4g7ph6hpxryv5vrk-wemux-unstable-2021-04-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457157-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/bcvd5rjv7mm9hsrqf5g0bkcrqj5fihgw-airgeddon-11.52 \
  /nix/store/xvklkv3bwf3jydq08rb77lpcs2cf7m75-arsenal-1.2.7 \
  /nix/store/8x9k3hf075kmqahm48jd95sd7lvpf23f-arsenal-1.2.7-dist \
  /nix/store/2b2qwaq92m0mq6cdb6shh8f0zn9cbqmk-byobu-6.13 \
  /nix/store/f5frsmfvzdc5grvmsmcz7c5m1ni2xgxi-clerk-0-unstable-2024-02-20 \
  /nix/store/kw8vl3i1k7dzny5fsg4i2zp0f1d1q36b-germinal-26 \
  /nix/store/qalfji9zddnr5swdz81xh65s5l45k6n2-hollywood-1.22 \
  /nix/store/p6jnvxxqpzm19im3knif9iqlcx5c11aq-hostmux-1.4.1 \
  /nix/store/w10875fqyf5zb5f5cj3h5dhk6yxzv3g5-overmind-2.5.1 \
  /nix/store/igrw0cbaczcrvhmwmqx95680nid72mwx-python3.12-libtmux-0.46.2 \
  /nix/store/75g9jj16mwvfm9w4vnzf0fx9zl64yhw4-python3.12-libtmux-0.46.2-dist \
  /nix/store/ll3c1yqq5qbddxrd0dkyqlma26ixxqxr-python3.12-presenterm-export-0.2.7 \
  /nix/store/wcbzag7pyb229igj4ljwfr9k9f2yyagj-python3.12-presenterm-export-0.2.7-dist \
  /nix/store/4p7rvbg5n9j85n2xjpihhjc0z5zl74ny-python3.13-libtmux-0.46.2 \
  /nix/store/4f99cl7m82hdncfxnw3fis6dqdjm1hhm-python3.13-libtmux-0.46.2-dist \
  /nix/store/wj33ym5nczb1hnk5bmvbbbr8bxkcy94z-python3.13-presenterm-export-0.2.7 \
  /nix/store/risj1s6sbwmkmbg57mcc7y6f6v4zaqg0-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/7jgwdna2plb1qyh3zf7y3p67k1vgrs19-tmpi-0-unstable-2022-02-22 \
  /nix/store/xsapgl8vk49xyjmvvpycj02j4yjn428d-tmux-3.5a \
  /nix/store/5n1i0sacmykc7nxxvijaqb1cdlfhw4zf-tmux-cssh-unstable-2015-10-15 \
  /nix/store/d6x63sjia3z1pb8a16cchv3slf3q5dga-tmux-3.5a-man \
  /nix/store/myhrm1gan4wklvxa0hcvb7xajcnw9wf8-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/wsfh8328159argpchgk9v4nqm5q6p07z-tmuxp-1.55.0 \
  /nix/store/a6ai62m6jmgxafl9dd4d3l5sfy04y2xd-tmuxp-1.55.0-dist \
  /nix/store/csh2dz4whq4xqmzyq25qfw6nbsviwswj-wemux-unstable-2021-04-16
```
---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- wemux

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- airgeddon
- arsenal
- arsenal.dist
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- tmpi
- tmux
- tmux-cssh
- tmux.man
- tmuxPlugins.pass
- tmuxp
- tmuxp.dist
- wemux
