From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 9.7.0 -> 26.10.0
Date: Sat, 31 Oct 2026 07:28:21 +0000
Message-ID: <547264.c6540617179@nixpkgs.nixlore.dev>
In-Reply-To: <547264@nixpkgs.nixlore.dev>
References: <547264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547264#issuecomment-6540617179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 547264`
Commit: [`26d8870b9bc71175ec89390030f206090b26f6fd`](https://github.com/NixOS/nixpkgs/commit/26d8870b9bc71175ec89390030f206090b26f6fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d8870b9bc71175ec89390030f206090b26f6fd..pull/547264/head))
Merge: [`e1e37c7b0a39994ff64d5778be56401102c06eb2`](https://github.com/NixOS/nixpkgs/commit/e1e37c7b0a39994ff64d5778be56401102c06eb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41176588986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyh22lh42af0qbayaypr3k100kc50q4w-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/3qzaianczbqllzvfw9b6zcwn47y9bv0d-opendmarc-1.4.2-bin \
  /nix/store/ywxz186yj7bk14fyhg0k06xc5k9m801n-perl5.42.3-maatkit-7540 \
  /nix/store/8p7inzdmv47r08bk639vsv9zdbwnwbf2-zoneminder-1.38.6 \
  /nix/store/jm204q1k15ghnsbi7nzn0i0wy3r6vhad-mylvmbackup-0.16 \
  /nix/store/vb6k09vfdax64j7y2nw5km4bdiqg2hyq-perl5.42.3-Mojo-mysql-1.26 \
  /nix/store/kzvbjy5r9plkbf20k56jdxkjam6fv7yv-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/ky8vxqsg3rjsqnfx0sy6j9ank3fmhici-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/f72bs9g0zsp99ah7amh1crp42x0s0ag2-perl5.42.3-Test-mysqld-1.0013-devdoc \
  /nix/store/vw4my78r6dx9y2p2xqg8hhn57g9hj3w8-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/j9snxqxjpvjibahid2p73hdyk1gjijg9-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/3kwg13lg4xc8qvmmwdj4wpapfbz814yi-opendmarc-1.4.2-doc \
  /nix/store/28zkw235gxrdm62x5k4npc92s7vkvnqj-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/f2qmlk62rwljsj6qck25b72ab62m058q-opendmarc-1.4.2-dev \
  /nix/store/p3mx76hxnidriw7xvilnrccydi7lw27s-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/gb1yjzakljjc1anf9dx6frpjy3rc36dc-mysql-workbench-8.0.46 \
  /nix/store/94whqcfvppwc4s57ih6v5zywjx6hgl1s-longview-1.1.5 \
  /nix/store/qbkjb7410swmk3ivvjrwfipjdx9b6qqz-sqitch-mysql-1.5.2 \
  /nix/store/421971vffgbkwfhjjb4qlcdn101859lf-libmysqlconnectorcpp-26.10.0 \
  /nix/store/iw07byg9izjfcvqk8vf6qxaw3by06plh-opendmarc-1.4.2 \
  /nix/store/8h7wps6ay5q88glm8w6hd7j27r72370f-exim-4.100.1 \
  /nix/store/ggm1knspav7l7661pi8d9br9iyk16pvf-sympa-6.2.76 \
  /nix/store/xamdilbr7xmxxvhnly65dyp05an5xsnx-percona-xtrabackup-8.4.0-7 \
  /nix/store/na0kxfmjd60mrny2izajki8rca4v3h9r-perl5.42.3-DBD-mysql-5.010
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fiph77hwiv8bbgyggy6wp7jbl9fjazgm-opendmarc-1.4.2-dev \
  /nix/store/dwq3fnw14pycn8w7v30m4gkz8r8yy4ra-sympa-6.2.76 \
  /nix/store/bv0kmvxfi4g11dbihvmkx3bkqw41lazk-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/l5brlg2rax766n7wjdxla0yrv1n2daib-perl5.42.3-maatkit-7540 \
  /nix/store/v4vhpg9nalblf1kaz3gn9wsnmmqaiv78-perl5.42.3-Test-mysqld-1.0013-devdoc \
  /nix/store/vq01wp3bw9dbxn8lrjim0s1yjcahscph-mysql-workbench-8.0.46 \
  /nix/store/2rmciypk7hf7gvwcamil6rjl6avf81gz-percona-xtrabackup-8.4.0-7 \
  /nix/store/9b6b4z1df2rzjg85b92iyiahs4yznah3-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/0mfn8vlxsn1j21a3qq8kdcczalbd0k3f-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/bgi2l31r2pyxvjlq59fn7qpjn3c9p526-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/6dx8fkb7cf7icwybhvnb1hm458ag08dc-libmysqlconnectorcpp-26.10.0 \
  /nix/store/rr27164h002d06pzpjz5jgy1fhwqabbs-opendmarc-1.4.2-bin \
  /nix/store/5cb1zkmfc55c8s1w8nj7cgdjp1wnzyy7-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/7yspch9bcdz872h47kwn8lrvrkysic8i-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/0v3g8gwk2sav3yvpdww2jri10di86y1m-zoneminder-1.38.6 \
  /nix/store/m8qf0mbh72zpvcip69hfcda02a7h8fm2-opendmarc-1.4.2 \
  /nix/store/ibiznlc85f95ird85baw3ghz8w6ra3c6-perl5.42.3-Mojo-mysql-1.26 \
  /nix/store/my8vjw33mm4li6cbnds135vz6bvim66a-perl5.42.3-DBD-mysql-5.010 \
  /nix/store/x7d3qrn6mksd95i6h5yg7xrb544z8fnr-opendmarc-1.4.2-doc \
  /nix/store/6nsymgj3425mbz20kb0nvjp2x69zz5iz-mylvmbackup-0.16 \
  /nix/store/w1iy9q0aw9ipnwwym3040mwxd7krimji-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/prs0bacdhk9dphsy9s7w1w93jdcbks12-exim-4.100.1 \
  /nix/store/89mj7wkwb6y60rxgmfd053q1hx9hwf3c-sqitch-mysql-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjy8mw7vs12yqdnsg65fj0lg7z5fzic9-libmysqlconnectorcpp-26.10.0 \
  /nix/store/4i637s7gssr62z2bqsp09k8zzcckxfic-perl5.42.3-maatkit-7540 \
  /nix/store/lag4vaakyil9kkacv90dcwkiq8vg1y7z-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/ik93z6mqn27kvsdgilkkiizic7azlqd0-opendmarc-1.4.2-bin \
  /nix/store/f254addwxyzagq3hnhak8amzk1130vzk-perl5.42.3-DBD-mysql-5.010 \
  /nix/store/x2n7ygd7vfva7pxgcrc1w0pvaqz5qz01-sqitch-mysql-1.5.2 \
  /nix/store/9d9b41wwn9fgsqwql5vpj9igw4q7k61g-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/0f6iibk4zzjbk66fjws5jkwl5q9s5isy-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/m7jp13lv2pq4ax4gmx7swwa7f7p6a6hk-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/s6rn50fkr2i3yv9gwhxn7b3fmbjkn68q-sympa-6.2.76 \
  /nix/store/a1iylvcw9ymrh5iq5w6ylhjhdaksjlzr-opendmarc-1.4.2-dev \
  /nix/store/r0nwfqx4ymp9kx9d7pi48hrvdg9w9n2i-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/5nsk6dslxwrzwbk15lpisq4s4jzpgl3r-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/wv9kma7hfqgdgxdg5n9wjkacdiv9ib3y-perl5.42.3-Mojo-mysql-1.26 \
  /nix/store/yq7hfx2021sq4r6mhxf5i40sar39928s-opendmarc-1.4.2-doc \
  /nix/store/65mv6gr6c1w4hn0mhdvy29xgqskbb0vq-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/nzj4hblj3mcd5987hd1zd5nv3q7zcxvn-opendmarc-1.4.2 \
  /nix/store/3yyvpq45wzfksb903r49z2n07vynqcb0-perl5.42.3-Test-mysqld-1.0013-devdoc
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 17 packages built:

- libmysqlconnectorcpp
- longview
- exim
- opendmarc
- mylvmbackup
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sympa
- mysql-workbench
- zoneminder

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 16 packages built:

- mylvmbackup
- libmysqlconnectorcpp
- opendmarc
- exim
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- sqitchMysql
- sympa
- mysql-workbench
- zoneminder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- libmysqlconnectorcpp
- opendmarc
- percona-toolkit
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sympa
