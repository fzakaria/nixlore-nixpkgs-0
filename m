From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 9.7.0 -> 26.10.0
Date: Fri, 23 Oct 2026 17:57:44 +0000
Message-ID: <547264.c6371356561@nixpkgs.nixlore.dev>
In-Reply-To: <547264@nixpkgs.nixlore.dev>
References: <547264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547264#issuecomment-6371356561
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547264`
Commit: [`75cd3c659e6a294c7c0e72967c3dde47e8724216`](https://github.com/NixOS/nixpkgs/commit/75cd3c659e6a294c7c0e72967c3dde47e8724216) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75cd3c659e6a294c7c0e72967c3dde47e8724216..pull/547264/head))
Merge: [`17e8e419929598b6ae23b7930cb530e5c99d6cb8`](https://github.com/NixOS/nixpkgs/commit/17e8e419929598b6ae23b7930cb530e5c99d6cb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39989500066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ypi21ndzzpclvv8y4krc0gi2k87mbs9-perl5.42.3-Test-mysqld-1.0013-devdoc \
  /nix/store/g6dg7hxi6bmjkl43h5hav29kb09if6hn-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/fm31yjdv2djav348z6givzx0ffgkvy8n-sympa-6.2.76 \
  /nix/store/idbim7mfc5dfzv5br4bx8dsv69kq2z8f-perl5.42.3-maatkit-7540 \
  /nix/store/3l43ynl6mkrrd0n49ymn98lcjvqvqy0g-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/828wsrg8j52y3r8p5vd7jc9gw8n6ypk3-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/90ijai2pml9h9ag7l4q1d4x4db5cb87s-sqitch-mysql-1.5.2 \
  /nix/store/0gfxh4sxkrm94g7mrip0h2c0lk57nz50-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/k3s4z1h5qzg2w1sw5az3ch29i5yxzz9w-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/w70n4hihwzr1380pwmgnx236c96jc6nl-opendmarc-1.4.2 \
  /nix/store/m9j223bd1b51gmza5b36k9sls6as0imw-percona-xtrabackup-8.4.0-7 \
  /nix/store/kyaq5p37mq71kj63apj955cqhpjfcvia-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/c5kn2cfcgnx10jfd5zis5n8pbzswfa9a-longview-1.1.5 \
  /nix/store/bfvk25p81qdf8n6aicssihkdfxgfhfdv-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/01dg4i347xilwfg81mra2c3mzs4va3yx-libmysqlconnectorcpp-26.7.0 \
  /nix/store/7ak2p8rhd8n8adzihgwl6h5mxvjhma6k-opendmarc-1.4.2-bin \
  /nix/store/zz6mx0nsln6asv3ydic1y1bpdd6ffi39-opendmarc-1.4.2-dev \
  /nix/store/j4nnnpwjcjqpi8644w9vrq1y1c56y6bf-zoneminder-1.38.6 \
  /nix/store/a1qg4bnl1jrd43j93c30yilx7l6mb82g-mysql-workbench-8.0.46 \
  /nix/store/8wc6bdxmdcj5fzg8rksxcfqnvz6by79q-opendmarc-1.4.2-doc \
  /nix/store/2rnykxsbg4l9dvk911racqjx7326v846-perl5.42.3-DBD-mysql-5.010 \
  /nix/store/4zm6hh55h7in6k69mql9asr8xsm22cag-mylvmbackup-0.16 \
  /nix/store/f9yw1zc9dybcr5i7jap90lnyrjdrykp6-exim-4.100.1 \
  /nix/store/8620yh12p0k1pz1qp7gqd7pkdy11adyk-perl5.42.3-Mojo-mysql-1.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1r5pm4l56y3aqijzvx0qi5snpd503iwf-mylvmbackup-0.16 \
  /nix/store/02vzs18xrisxf9ic3kmbsv69xjl71110-zoneminder-1.38.6 \
  /nix/store/ag44sj8l6rfbgpg8kdyvsw2ah1758cch-perl5.42.3-maatkit-7540 \
  /nix/store/2p1mlwjzp61k7c2s5f2w8gpjnwf32l81-perl5.42.3-Mojo-mysql-1.26 \
  /nix/store/r338hdb6x3ffjijz88nk29n27hjbdkvz-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/77psi655n78yhdd6qwr6iygc2bcrdv6b-libmysqlconnectorcpp-26.7.0 \
  /nix/store/7lnc6mdvbwdmwbizbc7fn4bkh3wp4l0k-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/80fmncrma70lhihwj49g2sld3yga95iq-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/bzsr63sgrsm19l7w0k5gbcp9mhpddpmq-opendmarc-1.4.2-doc \
  /nix/store/8sx47b76pdnjfmyvrjbnj4s54jn92bsh-opendmarc-1.4.2 \
  /nix/store/5a6icab2z8bkdsixfb7rqi8ma4ib5jw0-perl5.42.3-DBD-mysql-5.010 \
  /nix/store/97rhr5n4byq8qwbv4f33gpphwhba7h6a-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/x5l584zlwr0fdsc66vlg7qz4233gwndf-exim-4.100.1 \
  /nix/store/f5hdv6f4j8jj4g9vchbsrq3sxp6b2zzp-sympa-6.2.76 \
  /nix/store/v7k471aqnlqk4hm7mhqvwanrnq1a67nc-sqitch-mysql-1.5.2 \
  /nix/store/9lxrahhqakx8j90zbrcs2khk17s3r519-perl5.42.3-Test-mysqld-1.0013-devdoc \
  /nix/store/1h88821g1k62mqjv0i7i68iq8vnlf0ac-mysql-workbench-8.0.46 \
  /nix/store/3l1lfqjwqgjyg5bdycr7q0g25k316xsb-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/030yqc84py0pdgnmsgp1h1bajywnd1hr-opendmarc-1.4.2-dev \
  /nix/store/pz73qxlf8gk22m4qkh9byqz9r5y2y8l2-opendmarc-1.4.2-bin \
  /nix/store/bkwffz7wjfijrh855wy18s2xcbydn1yz-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/8zpkpr3w61wkqqwr79m5bm70g40w6ffy-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/6ancywn47wgl8sdvs2amvhjn1m2nr73j-percona-xtrabackup-8.4.0-7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8j0wn6zmpl5sz8dip7nnvws2hrrxqicr-libmysqlconnectorcpp-26.7.0 \
  /nix/store/3c1vr4qpm7d0lf9nxk4gssppy7fw2z77-perl5.42.3-maatkit-7540 \
  /nix/store/dnp2ndnapvpjhz5zsx09yl4378z6cwn5-perl5.42.3-Mojo-mysql-1.26-devdoc \
  /nix/store/lj2vv5jxby7wfrgr2fyi47s059w649bx-opendmarc-1.4.2-bin \
  /nix/store/9c408kklbnm0jnivfvr7j2ppzdajpzrj-perl5.42.3-DBD-mysql-5.010 \
  /nix/store/547afyv69vd0f5q8mxlanlxkc3ccn4wm-sqitch-mysql-1.5.2 \
  /nix/store/cbw21qif3l7846v8d3wmb7l0j9pvqg5g-perl5.42.3-Percona-Toolkit-3.7.1-4 \
  /nix/store/7m2sj2b6k1jy9fyzzhrv097k2mqpjja2-perl5.42.3-Minion-Backend-mysql-1.003-devdoc \
  /nix/store/qhbfvn020kjwqbxwzc0yzrdpb4kq3qi1-perl5.42.3-Minion-Backend-mysql-1.003 \
  /nix/store/hmb14562w2bcr1h47qsq72j6gbqn8c4b-sympa-6.2.76 \
  /nix/store/fpfsb1izbdph1qgim22dfpjq6zfxmi5c-opendmarc-1.4.2-dev \
  /nix/store/bcnxqhvfjnixch66d6ng4dh8d8ll0sjg-perl5.42.3-Test-mysqld-1.0013 \
  /nix/store/b49ywai69yd16jw4i3a6ssn4l2fjaji9-perl5.42.3-DBD-mysql-5.010-devdoc \
  /nix/store/ajgvcy3ixw0srpsi249333gw9hrndk20-perl5.42.3-Mojo-mysql-1.26 \
  /nix/store/kavwizhjvnw0k6m8rnw1dwbhiw8jc904-opendmarc-1.4.2-doc \
  /nix/store/9kcr993rnb4h7ikbzspfd2kig00rf1dz-perl5.42.3-Percona-Toolkit-3.7.1-4-3.7.1-4 \
  /nix/store/9z7nx19fdk8qcbd3zjf74sy8dqdhakf1-opendmarc-1.4.2 \
  /nix/store/jqmg756x8vvkvgf5z1456a1b38rd935a-perl5.42.3-Test-mysqld-1.0013-devdoc
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 17 packages built:

- libmysqlconnectorcpp
- mylvmbackup
- longview
- opendmarc
- exim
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

- libmysqlconnectorcpp
- exim
- opendmarc
- percona-toolkit
- mylvmbackup
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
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
