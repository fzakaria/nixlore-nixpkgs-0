From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydyf: 0.12.1 -> 0.13.0
Date: Sat, 24 Oct 2026 23:17:43 +0000
Message-ID: <578367.c6390784849@nixpkgs.nixlore.dev>
In-Reply-To: <578367@nixpkgs.nixlore.dev>
References: <578367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578367#issuecomment-6390784849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578367`
Commit: [`61c9d286ee9bffc12582f58de0a36b79464f9659`](https://github.com/NixOS/nixpkgs/commit/61c9d286ee9bffc12582f58de0a36b79464f9659) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61c9d286ee9bffc12582f58de0a36b79464f9659..pull/578367/head))
Merge: [`b5effdf53eb3eb48b4647b49e9e68c6e0cb2f7ed`](https://github.com/NixOS/nixpkgs/commit/b5effdf53eb3eb48b4647b49e9e68c6e0cb2f7ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140673732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgmcghys9c5bjh47brq5q0arkasn4zwg-inventree-1.5.6-dist \
  /nix/store/nlly7yfmplqz1190gqlzfp8k6b2l2vsc-python3.14-django-weasyprint-2.6.0-dist \
  /nix/store/a0d7r16rnaiwhssyzsxx621lfkzkyacc-render50-9.2.10-dist \
  /nix/store/0qnlqn4qb2zvychcl1sncknrji03g8b1-python3.13-weasyprint-69.0-dist \
  /nix/store/lllarn2hiy7v0ky01j6rx5wmpnln1a0g-python3.13-md2pdf-3.1.1-dist \
  /nix/store/42z8cbb4v38vmn7ljqk681qbaiqw0dyv-python3.13-md2pdf-3.1.1 \
  /nix/store/qr7zz204y8s6361n9527ky9sic7mn8xz-python3.14-flametree-0.2.1-dist \
  /nix/store/sdf0hgb1knqaqrvcfmmlism5b3fzxqfg-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/213apwvwzk3hrrp3x54k37xbbhw4snyk-python3.14-dnachisel-3.2.16 \
  /nix/store/91kswgz25sx6q19pl17cza4380gi8yl0-python3.13-pydyf-0.13.0 \
  /nix/store/sjmsrq117l7i47n5cfyjvqgdkdqr7jbp-python3.13-trytond-7.8.15 \
  /nix/store/lbxmm18n64c318hy4kr6qjckl2ri10sc-python3.14-trytond-7.8.15-dist \
  /nix/store/mm0wzh0ysk0kmbw320cdfkinypqwim93-python3.14-md2pdf-3.1.1-dist \
  /nix/store/wc6wyhjxrhhmxbla9g3n6xpd8fw65j1w-python3.14-django-weasyprint-2.6.0 \
  /nix/store/qarsg7ilfnxdy5c129vkpgfgdxjlfidd-python3.14-trytond-7.8.15 \
  /nix/store/jl3hf0ns1h4slqxpr8yvf4p9blyd18cq-render50-9.2.10 \
  /nix/store/aah7vxi84z7pyxsjrqayxqsb4bx4k5sn-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/r6s0hyyhzqfpvjwpyvmk1w61ybn7j1d0-python3.14-pydyf-0.13.0-dist \
  /nix/store/c83hbfp5qg1i436ir272g4nnav4x7qab-python3.13-django-weasyprint-2.6.0 \
  /nix/store/4z5kn94a7s09n2kbhi9qkbx23j77irqs-inventree-1.5.6 \
  /nix/store/15zrznhnkh76fjnvcisw0nq1hfmd5wxp-python3.14-weasyprint-69.0-dist \
  /nix/store/40a3wrcg2h0vvh6byifc7sj50x7xcqgi-python3.14-trytond-7.8.15 \
  /nix/store/s0bqx6r82s2ix3bqaibii0gqyky1655r-python3.14-dnachisel-3.2.16-dist \
  /nix/store/hilvmzrgjr195yw3vbzxz363sqvd2djv-python3.13-dnachisel-3.2.16-dist \
  /nix/store/qlp9p7dpigjalbncd0l4kiri5v3wr8ik-python3.13-presenterm-export-0.2.7 \
  /nix/store/bk4qflda50k6zhyzaivfvvxlkh7hg2wc-python3.14-flametree-0.2.1 \
  /nix/store/hjpjrdp2dhcibjmm31gs662b6x36ra2j-python3.14-md2pdf-3.1.1-dist \
  /nix/store/vz9hc0dkc3vqkpp4zhf8wc1da9zym8bx-python3.14-weasyprint-69.0 \
  /nix/store/0r0ddh0z14bw4fij22jg7yl9llxalv56-python3.14-presenterm-export-0.2.7 \
  /nix/store/2ph1qqv84q41ivwr3w98xfdr75ss7yw0-python3.14-trytond-7.8.15-dist \
  /nix/store/v28ryqsl1f8j73ldlg72zgifnmx698yx-python3.13-trytond-7.8.15-dist \
  /nix/store/kbb5iyi9rgxpw40vx62kasi2d5bw01ks-python3.14-md2pdf-3.1.1 \
  /nix/store/vclyszpf3rpydga0klxib61mdhjb5jsv-python3.13-pydyf-0.13.0-dist \
  /nix/store/4zbxcikvqk1qlhmvngyq2qlk02w73dx3-python3.13-flametree-0.2.1 \
  /nix/store/pwm0s3rbh85p780l1hriahjvg6vkzl88-python3.13-weasyprint-69.0 \
  /nix/store/hx7nc0pvs9b8lwprscnvscy8hqyg7yla-python3.13-dnachisel-3.2.16 \
  /nix/store/2002j9yi9bppg640yrksx893la89s84a-python3.14-md2pdf-3.1.1 \
  /nix/store/6hpi7hhmi8f33c67shjsgsk0975h0z0l-python3.13-flametree-0.2.1-dist \
  /nix/store/xyfhlpy3jbschs1sdz7swrlh0y3c99xh-python3.13-django-weasyprint-2.6.0-dist \
  /nix/store/5srdxg7r9ky1qysi59wg7f5ig33ciy8l-python3.14-pydyf-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srpxgf5i0hmdw164kwvqk08kcl0s6ars-python3.14-flametree-0.2.1 \
  /nix/store/7f70hds3f0sfi7hhhz874ismbmh9qx8w-python3.13-presenterm-export-0.2.7 \
  /nix/store/n3k0dfvgagx8xkzblmylsn4g8l4975v4-python3.14-md2pdf-3.1.1 \
  /nix/store/c91cm92kq8bpc1gld503vcshi2i7kx9q-python3.14-django-weasyprint-2.6.0 \
  /nix/store/6al4almyx6lm1mylcmc2lf313vsjfw5i-python3.13-trytond-7.8.15-dist \
  /nix/store/858ahfpi3by7k825d8mmv2hyr7sw6lgl-python3.14-trytond-7.8.15 \
  /nix/store/h16gvarcsrnbz1scj9w18c4p71b5hd3f-python3.13-weasyprint-69.0-dist \
  /nix/store/qr41sjrncpaabywmr0bq6z3psc21h25c-python3.13-weasyprint-69.0 \
  /nix/store/m1l3hir3rrs230kc1nw4df6gk1q4brvm-python3.14-md2pdf-3.1.1 \
  /nix/store/a0wqak9fxbaf2s315y15zywksdfp452i-python3.14-dnachisel-3.2.16-dist \
  /nix/store/shkb0a9f109rgpwapc3mn9xy642ch7r6-python3.13-md2pdf-3.1.1 \
  /nix/store/l7z1w3a0b0sd05v6vmknqdqws64c2pyi-python3.14-md2pdf-3.1.1-dist \
  /nix/store/dbw1vcyaim94ww8wjl10vjjsi7w6pcf5-render50-9.2.10 \
  /nix/store/89j1kjrg9bncbs4ilpms56h4g26kw28b-render50-9.2.10-dist \
  /nix/store/42k0qrm9ks800pkk2aspmwkc646np9ld-python3.14-weasyprint-69.0 \
  /nix/store/l1fpxc9czqrbhvjn5am0y8c2cb297i67-python3.14-pydyf-0.13.0-dist \
  /nix/store/hbfazvhgjy6d3ckhrzhpckkh2xy0glfg-python3.14-presenterm-export-0.2.7 \
  /nix/store/b1w4a5sdcp12b5ib14ac87jrn0pb1b9f-python3.13-pydyf-0.13.0 \
  /nix/store/7x2q3275l4cpvinvp55ann9jgm9njq31-python3.13-pydyf-0.13.0-dist \
  /nix/store/cirxpvnzvjvlfas08zmp0in482kx1s6s-python3.13-trytond-7.8.15 \
  /nix/store/l29hsnfn8k3ywjwxv6c0a0i0w7gj3qwn-inventree-1.5.6 \
  /nix/store/qpdvpvrblajcd53b6bjgai2y30wih1zp-inventree-1.5.6-dist \
  /nix/store/gbpm64wk62kbnc70l3xq5yj5b0i4f318-python3.14-flametree-0.2.1-dist \
  /nix/store/anipk3pv3fl9fqjnca68h7b43bg3lpq6-python3.14-trytond-7.8.15-dist \
  /nix/store/sgji3hqy327sz9p9hzblafvsbskb9vki-python3.13-django-weasyprint-2.6.0 \
  /nix/store/ck4clk58pppzhcmhgcars74jnxp4c5fl-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/9cn0wzf74iwvg50y3k6n58app7479q1a-python3.14-trytond-7.8.15-dist \
  /nix/store/xhc1m72iv6lnh3fsv6w9j2yp1p4vki4a-python3.13-flametree-0.2.1 \
  /nix/store/vksbzsj6jhf3agc0vxiyv74armb79dvw-python3.13-dnachisel-3.2.16 \
  /nix/store/q62g834c6hfynlysbi30q5wc0vp6zmgz-python3.14-django-weasyprint-2.6.0-dist \
  /nix/store/0ir91xndzfs9rb2f117gks3rsm2isiap-python3.14-pydyf-0.13.0 \
  /nix/store/n46krw7isijlky7cinng1ngl9s14vdmq-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/mnnrjliznfry38jpafd8pjyam8r6pw8r-python3.14-weasyprint-69.0-dist \
  /nix/store/y7wb8g5zsrb951ifql0ybv0kfbj4jqv0-python3.14-trytond-7.8.15 \
  /nix/store/ja70kyg280dfdy1ql5jx3r8nim98qrqx-python3.13-md2pdf-3.1.1-dist \
  /nix/store/m0apg99dkp4p18790ar1r1i8b5lm7h56-python3.13-django-weasyprint-2.6.0-dist \
  /nix/store/q7cfxqw9ccwp3vnwqib7wxf8vcsdcxhy-python3.14-md2pdf-3.1.1-dist \
  /nix/store/4zz8c114yc1qi094pxcphdnnkr56mwki-python3.14-dnachisel-3.2.16 \
  /nix/store/rah0bikmv9cj9n5yp79hlfg5xa2dqp7v-python3.13-flametree-0.2.1-dist \
  /nix/store/57f7pjzx7qbqil2f1a79y4bnxagncvjs-python3.13-dnachisel-3.2.16-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4a3s07bz35l9id4ikkyg7vmmw3gx78wb-python3.14-weasyprint-69.0 \
  /nix/store/l7yxh308xqb2sys9bd479l6fi96yf869-python3.13-presenterm-export-0.2.7 \
  /nix/store/rzk55819krb7a6ip5cp49nb49my2gvbv-python3.13-md2pdf-3.1.1 \
  /nix/store/83x72nvrbcjlfgx6rclrz5bj6crfgk01-python3.14-weasyprint-69.0-dist \
  /nix/store/nbk8zxgdpnw0p1j68nbj0p3v16jqzmr0-python3.14-pydyf-0.13.0 \
  /nix/store/hz1cw2ksybdgwsrvzc0gzk5rys2gg5ll-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/ilfmgpdvay87wywxn7zd8wma8hhwny35-python3.14-md2pdf-3.1.1 \
  /nix/store/i74dcb92824by0w24iwnarnlx8ldzhnm-python3.14-pydyf-0.13.0-dist \
  /nix/store/ys9x6acgzk13wkj0i4xwwn0afksjsjdm-render50-9.2.10-dist \
  /nix/store/insa7jwpwkxz7cd1laci6ifj1w1id5l4-python3.14-presenterm-export-0.2.7 \
  /nix/store/r5y4gpr57h86q2wc5nm9af1shp3jp2zq-python3.14-md2pdf-3.1.1 \
  /nix/store/i5yxnwq10fmcd50ngp043dygdc567l2l-python3.14-django-weasyprint-2.6.0-dist \
  /nix/store/k2plbqj8xh2s7b700a89pkcw50rp43w9-python3.13-django-weasyprint-2.6.0-dist \
  /nix/store/7iasnap9lm0nby031d7r7bs1xv17g0sp-python3.13-md2pdf-3.1.1-dist \
  /nix/store/sqbxh2pv87z383xc32fxd3d1ri627m5h-python3.14-flametree-0.2.1 \
  /nix/store/37afz1xj3br9s7ry0p4lgprhw7g1z67x-python3.14-md2pdf-3.1.1-dist \
  /nix/store/jymcy7fricvp045cldci175b8bhmc8gg-python3.14-dnachisel-3.2.16 \
  /nix/store/0wif96qv3jvd0q4srnjm07klxhm0pib5-python3.13-pydyf-0.13.0 \
  /nix/store/bcmfdqnz48qmvbimfd7cpzawgy3ikghv-python3.14-django-weasyprint-2.6.0 \
  /nix/store/xxzvrxxw60f4ljfwclj6r8jp8sfgnvm5-python3.13-weasyprint-69.0 \
  /nix/store/1rivn1zb3wm2w2s2sd1pynysy338v0p2-python3.13-django-weasyprint-2.6.0 \
  /nix/store/dnjn25a4yjkav4nxvisfkqmd6q172f3q-python3.13-flametree-0.2.1-dist \
  /nix/store/cg8d9lfl92jlb3jc9iwlc87ir1rd4mjh-python3.13-dnachisel-3.2.16 \
  /nix/store/caqal6qf1l9qlr7kzig5x8ip4b6i6c5d-render50-9.2.10 \
  /nix/store/k88f03jpi701f2pw0zqm47ygm8x3wfhh-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/ahk9qmq2rd3cp097z2n9prqfhw9vqsav-python3.14-flametree-0.2.1-dist \
  /nix/store/31i72ydvblzf2slvlr6msa564xg24skq-python3.13-flametree-0.2.1 \
  /nix/store/3gp0g4cs36rln54y9z4a3h34gn1jrmmv-python3.13-dnachisel-3.2.16-dist \
  /nix/store/l7ydji5jsva0dv1dx4bgqwf7y0jmhlh1-python3.14-md2pdf-3.1.1-dist \
  /nix/store/6s09hlanw70cpddjc24l3id9693iwfgx-python3.13-weasyprint-69.0-dist \
  /nix/store/ql78n9253rxhk000jdhh8mijvnk8q3pb-python3.13-pydyf-0.13.0-dist \
  /nix/store/vx0324pd7hs6mclifbiapkfjbap65ng9-python3.14-dnachisel-3.2.16-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 20 packages built:

- inventree
- md2pdf
- python313Packages.flametree
- python313Packages.md2pdf
- python313Packages.django-weasyprint
- python313Packages.pydyf
- python313Packages.dnachisel
- python313Packages.weasyprint
- python314Packages.django-weasyprint
- python313Packages.trytond
- python314Packages.flametree
- python314Packages.md2pdf
- python314Packages.dnachisel
- python314Packages.pydyf
- python314Packages.trytond
- python314Packages.weasyprint
- render50
- trytond
- python313Packages.presenterm-export
- python314Packages.presenterm-export

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide
- froide-govplan

  :white_check_mark: 20 packages built:

- inventree
- md2pdf
- python313Packages.flametree
- python313Packages.md2pdf
- python313Packages.presenterm-export
- python313Packages.pydyf
- python313Packages.trytond
- python313Packages.weasyprint
- python314Packages.django-weasyprint
- python313Packages.dnachisel
- python313Packages.django-weasyprint
- python314Packages.md2pdf
- python314Packages.flametree
- python314Packages.pydyf
- python314Packages.dnachisel
- python314Packages.weasyprint
- render50
- python314Packages.trytond
- trytond
- python314Packages.presenterm-export

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 16 packages built:

- md2pdf
- python313Packages.django-weasyprint
- python313Packages.dnachisel
- python313Packages.flametree
- python313Packages.md2pdf
- python313Packages.presenterm-export
- python313Packages.pydyf
- python313Packages.weasyprint
- python314Packages.django-weasyprint
- python314Packages.dnachisel
- python314Packages.flametree
- python314Packages.md2pdf
- python314Packages.presenterm-export
- python314Packages.pydyf
- python314Packages.weasyprint
- render50
