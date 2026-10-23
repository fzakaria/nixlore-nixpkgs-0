From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oras: 0.2.42 -> 0.2.43
Date: Fri, 23 Oct 2026 06:43:58 +0000
Message-ID: <555887.c6359152130@nixpkgs.nixlore.dev>
In-Reply-To: <555887@nixpkgs.nixlore.dev>
References: <555887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555887#issuecomment-6359152130
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555887`
Commit: [`e3603dca5874e3da70400bdae2dc20a2caf7e403`](https://github.com/NixOS/nixpkgs/commit/e3603dca5874e3da70400bdae2dc20a2caf7e403) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3603dca5874e3da70400bdae2dc20a2caf7e403..pull/555887/head))
Merge: [`fe676df023947a69d0571d764b21c3033ffdf773`](https://github.com/NixOS/nixpkgs/commit/fe676df023947a69d0571d764b21c3033ffdf773)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39912852149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45h60lygcyw8mvginv9nzsaydjz5mah0-python3.14-oras-0.2.43-dist \
  /nix/store/6cf7gb01hzkcwvab5526b3qv9mmlmy7a-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/zfsyaz7z1ifbx66dvnh8mjkkp0yfd3d2-vunnel-0.64.0-dist \
  /nix/store/fp5cxc7f96cz7l3kcyg3ckf8ww2mfkn3-blint-3.0.5 \
  /nix/store/hbkj7a1yb3fdm8n8csivzsf79z1284mh-python3.14-ds-analysis-lib-6.3.0 \
  /nix/store/cmciyx4n6dj6mhhlhfk93pxybyf4g8xw-vunnel-0.64.0 \
  /nix/store/37j41ky5h88z7fjv9hb9bmcw3x1gi021-python3.13-oras-0.2.43 \
  /nix/store/fpmjykcljcwpmh5rlv3clxams6fgsfxa-python3.14-ssh-2.0.9 \
  /nix/store/hibhmq8kfbc962l27cpdjlca1x972rjz-dep-scan-6.3.0-dist \
  /nix/store/7warkb074q3zp2320lvfjbgndyjrnc2c-python3.14-ssh-2.0.9-dist \
  /nix/store/15m8jrnnmwzlgxmr1wjzl9m0jy1aqya1-python3.14-oras-0.2.43 \
  /nix/store/y3mxd4c98pw1vv58yfi6kjgx954k88sg-python3.13-ds-server-lib-6.3.0 \
  /nix/store/6mg17zq037q7b2zgfpmhmrs83ycqvqxi-blint-3.0.5-dist \
  /nix/store/hq4ka2x6mq5f5jzmmhjyhiq2jgdz7n7c-python3.13-ds-analysis-lib-6.3.0-dist \
  /nix/store/cfr7wjh0cg88phvwwy0wfrwgcaav61ij-python3.14-ds-server-lib-6.3.0 \
  /nix/store/im58fixh96z5lwf545sbrqp7grgdjkgc-python3.13-ds-analysis-lib-6.3.0 \
  /nix/store/dl7d6wwffyv9xpb30a0d6qs86yp2vsm3-dep-scan-6.3.0 \
  /nix/store/cglcj9vrsdha6gxvplrx13rvlr90q5k7-python3.13-oras-0.2.43-dist \
  /nix/store/1xkdrpi52z6hfmi9rpvvzmwi4sr9lif4-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/iaga3y369jylp8s2afc7xqj657nl9bl9-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/h46xazhrccnk54mfa9jqyxassd9xq8sv-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/h33z6mc8agsh683xp1d8qfhjx7vm29sr-python3.14-ds-analysis-lib-6.3.0-dist \
  /nix/store/431kdvj8sxf3s3f52z7xnbf2bagh30w6-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/kyy5ahacr4hzybkbqrxxgfhpc7k5zlgp-python3.14-appthreat-vulnerability-db-6.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7qxc298z66fhslnj6ihcxb6s81bmim3-python3.13-oras-0.2.43-dist \
  /nix/store/vc5ilckgwpq6z6vb0gzx0ldxrwf7pkfz-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/8py5k77z1klqjsd0sap3ngalajypvidi-dep-scan-6.3.0 \
  /nix/store/rpifcxan8hvdjx5wwf3xvbkr01lm8g9g-dep-scan-6.3.0-dist \
  /nix/store/0b36qbrma6rxj079ja0na93z1yvi6658-vunnel-0.64.0-dist \
  /nix/store/fljlzj38cb8az20vydlbybrbazgrhwgb-python3.14-ds-server-lib-6.3.0 \
  /nix/store/351h38za3bw59b0zw0h0jj5av21k63hi-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/08dl5ljfwjmq8wgfndm4fxz12sp8da2j-python3.14-ds-analysis-lib-6.3.0-dist \
  /nix/store/q0gdzdkj43h8kyxjsga9m5cc92b6zb6k-python3.14-oras-0.2.43 \
  /nix/store/yisg7zpjpjk516a94chw5i1j144aphml-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/5l6q2zwj5w0xdl5k7mkm73lf7vm1irgg-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/ppp2icbz3qpf158mv7lllxh9xnv8r3nh-python3.14-ds-analysis-lib-6.3.0 \
  /nix/store/7rb6rq94znw9wla38pjd9nqxn2mzm1j6-python3.14-appthreat-vulnerability-db-6.7.2 \
  /nix/store/lx923vdfzhdgf5vp3ni5p4s99pkkbh96-blint-3.0.5-dist \
  /nix/store/yxxp3gqda967jhgzi5r0vr2ivl3cif7r-python3.13-oras-0.2.43 \
  /nix/store/m2dr1m39b7dgllsxvw3hxgl87fhjvs1y-python3.14-ssh-2.0.9-dist \
  /nix/store/0x0q2vs67xwib6ap3k1mqhdvj8jplwz5-blint-3.0.5 \
  /nix/store/d0w704lgasms42wfli9isg4hfm6mlv03-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/nq0c1wqjginsnvhl3ildxv8qs7c4nf6m-python3.14-ssh-2.0.9 \
  /nix/store/phbnja9hr2ymnhppg7g5pipdn7czf61n-vunnel-0.64.0 \
  /nix/store/yzsg698pmqgp4bn6hdlj882rh8fnjg40-python3.13-ds-analysis-lib-6.3.0-dist \
  /nix/store/15faynbhmq274vzx4sl84f3p2z4qzx26-python3.13-ds-server-lib-6.3.0 \
  /nix/store/3szrb6gg0q5l4ax8nvz1844rbc6jpgi2-python3.13-ds-analysis-lib-6.3.0 \
  /nix/store/yjjxdqjzgmmp2xi4kbpapb68al74s5am-python3.14-oras-0.2.43-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vl67zgr0r2vsxficlmik4a49j8myjhd7-python3.14-oras-0.2.43 \
  /nix/store/li55afr6mqjhvzxxhirrb9pdkfm69y18-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/c25yb52h71f3gx4xv7030ypzbfm0vj2i-python3.13-ds-analysis-lib-6.3.0-dist \
  /nix/store/7ahwk4r0q3dcbvvnyrbqmg464nyc5z4n-vunnel-0.64.0 \
  /nix/store/9asgyw1pw2pslvh9c0r8s91dxdf151d4-python3.14-ssh-2.0.9-dist \
  /nix/store/h27dn4i8vd549wra79mxrmng4wsix2q6-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/33l45i5mqvvma61mr4x1fjfwx5yhsw98-python3.14-ds-server-lib-6.3.0-dist \
  /nix/store/d2crfc2ygv0dydq1nij9620xn0dcjf6w-blint-3.0.5 \
  /nix/store/mlbs9aidgfb6w7apjv50pi6w52yil1v0-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/40bq8ry1ffbssa57y4wlqd6pb5833r1z-python3.13-ds-server-lib-6.3.0-dist \
  /nix/store/yk8rm0ywzaw0bb7rv7472cawa01z6am0-python3.14-ds-analysis-lib-6.3.0 \
  /nix/store/n4vqfva93grah35dlx6k6535wsg7i3pv-python3.14-ds-server-lib-6.3.0 \
  /nix/store/zj9mi232chssrdwfkw3lnn4j38pl2vqj-python3.13-ds-server-lib-6.3.0 \
  /nix/store/zknbj4zgfqis4hm94ijzca4r9yq1ypbr-python3.14-appthreat-vulnerability-db-6.7.2 \
  /nix/store/0df08l5l387iw51rz8mfqw5j6rxzlls5-dep-scan-6.3.0 \
  /nix/store/00jrhd6fc44w93xz3p34cx4i660c65b3-python3.13-oras-0.2.43 \
  /nix/store/08zpll1nmr33dmdj15kn0dfa3121bvhq-python3.13-ds-analysis-lib-6.3.0 \
  /nix/store/p05139fhxkpabpcgbkav4j04jn39l7kh-python3.13-oras-0.2.43-dist \
  /nix/store/97jy1r8rgjcgmk2fc8cxrmmybfrk055x-python3.14-ssh-2.0.9 \
  /nix/store/6i275b4danpmw02li2b9xy3smijz4kci-blint-3.0.5-dist \
  /nix/store/vi8p8wqnq3wfwwkgdgfbn0llza3ykv4k-dep-scan-6.3.0-dist \
  /nix/store/pgq2gcd58kz5pqcqj12zcrxrx301njzi-python3.14-oras-0.2.43-dist \
  /nix/store/lp9rcjvl8vw9zzn79qcas6ky9wm93vhi-python3.14-ds-analysis-lib-6.3.0-dist \
  /nix/store/4bvqj854rq6rykx191cps1ly6c6xjzsx-vunnel-0.64.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.k8s-extension
- azure-cli-extensions.connectedk8s

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- vunnel

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.k8s-extension
- azure-cli-extensions.connectedk8s

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- python313Packages.ds-analysis-lib
- vunnel

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.k8s-extension

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- vunnel
