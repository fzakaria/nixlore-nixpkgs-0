From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialog: 1.3-20260107 -> 1.3-20260721
Date: Thu, 26 Nov 2026 02:18:25 +0000
Message-ID: <593124.c7180672342@nixpkgs.nixlore.dev>
In-Reply-To: <593124@nixpkgs.nixlore.dev>
References: <593124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593124#issuecomment-7180672342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593124`
Commit: [`1a441faac5736f8dd23ab8caa3e100fae88a4900`](https://github.com/NixOS/nixpkgs/commit/1a441faac5736f8dd23ab8caa3e100fae88a4900) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a441faac5736f8dd23ab8caa3e100fae88a4900..pull/593124/head))
Merge: [`87533ed74f0a2131d1b07b6fe94435deb17bc4eb`](https://github.com/NixOS/nixpkgs/commit/87533ed74f0a2131d1b07b6fe94435deb17bc4eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45740277808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3g10bn1m9rziigxhhm288mh80zm6iba-python3.13-certbot-dns-route53-5.10.0 \
  /nix/store/vl3z306nmigx3qq179vimimf6mbvh1bl-python3.13-certbot-dns-rfc2136-5.10.0 \
  /nix/store/dw6ail0wd28s95l294hzd0kfq947qa02-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/s3b2jbz1gw5w5cngx9a7hdbql4wbmix9-python3.14-certbot-5.10.0 \
  /nix/store/nf1r2pjhx2xaix0dm7wihz41d1idgb77-python3.14-certbot-5.10.0-dist \
  /nix/store/rxv7jf4p47kx58440lr38awzy9p26s8h-python3.13-certbot-nginx-5.10.0 \
  /nix/store/h2lnzpxb1rsn1vw6svvvqxg47k2a526v-python3.14-certbot-dns-google-5.10.0 \
  /nix/store/nccqplcg1cglf4fd2phi489xw8rmk3wq-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/f67f94j0llmnzrcz3ds3msc62s4qvz6p-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/m9bhh8cgp2hnwxgp80qi5dkjpbxb6ckg-python3.14-certbot-dns-rfc2136-5.10.0 \
  /nix/store/1c1wc2ygix9cis35316ah815dh9zb84g-python3.14-certbot-dns-google-5.10.0-dist \
  /nix/store/hqmmlbmmiqp6l99vjhvb1dq0w6kcz74r-python3.13-certbot-dns-google-5.10.0 \
  /nix/store/r1wch1ql1bwiyksd7l8m7zdah3xiwnaz-python3.13-certbot-nginx-5.10.0-dist \
  /nix/store/z18wrxhmglhjnmjp7s8lf7cvi1sfsl3l-python3.14-certbot-dns-ovh-5.10.0-dist \
  /nix/store/zl36i41a0qy3kqhp9wi49df80zmn3l8m-python3.14-certbot-nginx-5.10.0-dist \
  /nix/store/y8lhyyyz7ksqjkikbha54fnxpf6jx3aj-python3.13-certbot-dns-google-5.10.0-dist \
  /nix/store/91k47is1xhiv76746590s20kp0banp74-certbot-with-plugins-5.10.0 \
  /nix/store/mc9v7xmyqh5z9ww7hnhn31jqhbyz3jgw-dialog-1.3-20260721 \
  /nix/store/na058kmybh47bvpjhz0is01bjkxspbfd-python3.13-certbot-dns-ovh-5.10.0-dist \
  /nix/store/a4gy9vdcl23pmwx51c1yb50yjylnsidn-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/1iqjsqpwm4vly1xsm95gxbsz4gk9zk5s-python3.13-certbot-5.10.0-dist \
  /nix/store/180ky3r1nnh7y56x0ffzn1fikni4sb6d-debian-goodies-0.88.2 \
  /nix/store/hs7ghglyiz5igzc0qsawrzd5ak6znii5-wifish-1.1.4 \
  /nix/store/m7kxaisc6pa9znc1pdhc1vwgci49d8qk-gammu-1.45.2 \
  /nix/store/djjdn2c0vv0iq618wphi69ps32cafzf1-python3.13-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/g69jib765s5vn5zk8yj6ks89rnq1a0hp-python3.14-certbot-dns-route53-5.10.0-dist \
  /nix/store/8m2qm2600nyswscybyz58d4x750x2bcz-python3.14-certbot-5.10.0-dist \
  /nix/store/ifrk673asz0y9nd53la66c2xj95kjsfb-python3.14-python-gammu-3.5.1 \
  /nix/store/v1bc0gkpi39szkz4l3z7azzv5n92vrjp-python3.13-certbot-5.10.0 \
  /nix/store/47zd35k67zqv9q4glf1zn3fhrn2620f7-python3.14-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/45v6qs2irnqg928xy04x87lywcy2dw8s-whitesur-gtk-theme-2026-08-08 \
  /nix/store/jv82fcxbr7lnknhviymr9361zkryvjwy-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/f9kg7clj7jjp4gpx3myk2jhg9gkfr9fz-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/8qs8m9w1l23sja9w5fghbm2mms7xj8mx-python3.13-python-gammu-3.5.1-dist \
  /nix/store/zl5ihgjbj1b9zccnw8sj00ajf00vsh80-python3.13-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/a55xavz4wry9q0nr6v8wnvb1ds42vvk6-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/rp1g2ndb8k7mn335n9phbzkfrg9m3jrw-kabeljau-2.1.0 \
  /nix/store/da9y34pj1q2z3hkp470jn645n3mynh34-python3.13-python-gammu-3.5.1 \
  /nix/store/064m1yyjvl7h08i2fqi9wqacbinr51hh-python3.14-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/g8jy939kff0in76c7nclmqwmrqn9248z-python3.13-certbot-dns-route53-5.10.0-dist \
  /nix/store/c3gkl1kb6dkh32p2w1nnsa0m05d63wwj-python3.13-certbot-dns-cloudflare-5.10.0 \
  /nix/store/9pr6k459iyvy7sfhrmdfabb1h77s3hyf-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/gg7ngrb1aiay2mms3ya9wcgrnhbya1p2-python3.13-certbot-dns-ovh-5.10.0 \
  /nix/store/rv2dzsb1wczjmlhfasnajp3x8wy3gvpj-python3.14-certbot-dns-ovh-5.10.0 \
  /nix/store/qlws5vvfa4gcww0d3yxkp63a9s5g5gr8-python3.14-certbot-dns-route53-5.10.0 \
  /nix/store/1z79iiv584iiv1dlc9kbx4awp6fqd8c6-python3.14-python-gammu-3.5.1-dist \
  /nix/store/m1amqqx9l40hz6qlwjjj8zs3iciwpfyz-python3.14-certbot-nginx-5.10.0 \
  /nix/store/fhjp0a6crafa47yndxn7y4491892ls2m-python3.14-certbot-dns-cloudflare-5.10.0 \
  /nix/store/nvf931mbxggq76fyhjp0vnfsznxbmcv5-python3.14-certbot-5.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xgzn5qgm5daphi8xym3fb3hgg29xz18-python3.13-certbot-5.10.0-dist \
  /nix/store/6d4qd686m6q2dk4brnnlpd3wgy2q6c72-python3.13-certbot-nginx-5.10.0 \
  /nix/store/njkahnrxqh8q76jyj7bnx1krq50cr7im-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/h1gayw7vn8nwvr7wr32wa6ad6azdp1fd-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/ya39fm471f5pclzypzgs1jgfnzkmlz38-debian-goodies-0.88.2 \
  /nix/store/sacqcz7g0bq0izwq4zf5d4rzylqwvzfd-python3.13-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/9qygxkh9qjc6a9172h19q2dihl22dgl2-python3.14-certbot-dns-route53-5.10.0 \
  /nix/store/bfvk9hs64r13nxg5nxdqqfihzjpnzl7z-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/l8ydq0gzlzxph4wj27k1qcpjaq5fsazd-python3.13-python-gammu-3.5.1 \
  /nix/store/wb8ky8p9187dwhbkkdri2m4d4pxqihn3-python3.14-certbot-dns-ovh-5.10.0 \
  /nix/store/ggpbkqsbxj986f4gdf29p6qckzaq2fzy-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/gl1hh82lyga3vzf0cf46zp7sh7c1jy6z-certbot-with-plugins-5.10.0 \
  /nix/store/pcqm3bpyv1hs9sqdk5kqw4qasby2y92z-python3.13-certbot-dns-route53-5.10.0 \
  /nix/store/g8v8zr2qajwzwk0pibpzl58rdwj45lj5-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/qzln38klq2qzx0nfjpmdzyv8a1wm4k8j-python3.14-certbot-dns-rfc2136-5.10.0 \
  /nix/store/g1bcy911hqv5p766cj2pd750sc8djjq5-python3.14-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/8z9ahlf1hqwh513z462z1rg7kyd3n3qg-python3.14-certbot-5.10.0-dist \
  /nix/store/0wdxs9zjnfjzip0bfxzqgpvih0bcdvz5-python3.13-certbot-5.10.0 \
  /nix/store/kh7h5lbdimlh1b6f3gsa00550n676sj0-python3.14-certbot-5.10.0-dist \
  /nix/store/yq7jp420q26f27ams025zxv7xir4340v-python3.13-certbot-dns-google-5.10.0-dist \
  /nix/store/x8irjqqkhay3dpyk843rxrxykq8wrdx5-python3.14-certbot-nginx-5.10.0-dist \
  /nix/store/ik4iig407wamim3zsq2xr2qapcc2fhv0-python3.13-certbot-dns-google-5.10.0 \
  /nix/store/61a4zhssgbkpxdw099pl5biqqxy1m46q-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/r1mimx7s0pxm9il46xxsgiwr2q82p42r-python3.14-python-gammu-3.5.1 \
  /nix/store/czxdjryk7sc9g2iqy364k5q5xj3y23yr-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/6j9h5s5hy4xlp5r0vzkg9pz96xgjb0kh-python3.13-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/grw50bj0sxy1q8mjjwdls3hmkz4jn6pi-python3.13-certbot-dns-rfc2136-5.10.0 \
  /nix/store/afdi6rp5js3mzy84m8kql17p6d2xvkb3-gammu-1.45.2 \
  /nix/store/rgpvsl2gf4bl32yk026whg2pc19x7ic4-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/p4s26jlb5snf4bmrw2k97psrw1ffh132-python3.13-certbot-dns-cloudflare-5.10.0 \
  /nix/store/wzkwzx8c55985cx0ngzzmjaz867qvr31-python3.14-certbot-nginx-5.10.0 \
  /nix/store/d0hdlg3p6hncqffssajzk4bipkg70z16-python3.14-certbot-dns-google-5.10.0 \
  /nix/store/a66c7ni614r84gf7w0bmwgxvhjl59dwc-python3.14-certbot-dns-ovh-5.10.0-dist \
  /nix/store/mqd8m53cs3hng5ry6jd1f2rswbbiqybq-python3.14-certbot-5.10.0 \
  /nix/store/sdp7y7rbqny3qalkki8xw8k1ny7nqyp2-python3.13-python-gammu-3.5.1-dist \
  /nix/store/dj18r40wmdiyfz0g6bgh3h97vnc8dh9j-kabeljau-2.1.0 \
  /nix/store/d92pxjrqy374vj3pmk1kmq3ra9pb3lgq-python3.14-certbot-dns-google-5.10.0-dist \
  /nix/store/8i13fpz09w4lcvdysdlxykqgk27981yg-python3.13-certbot-dns-route53-5.10.0-dist \
  /nix/store/qg26bb9sb53kxr3gllnx52qmdhhic8s4-whitesur-gtk-theme-2026-08-08 \
  /nix/store/xzx5kvnzcq2jq4lpfz0pq74qn5qq32w2-python3.14-certbot-dns-cloudflare-5.10.0 \
  /nix/store/b386xrb7njwhcaq0yhxg2mwkm11j0f5l-wifish-1.1.4 \
  /nix/store/3aba1f1dcq5r67nxirab9agb9i4ldvyi-python3.13-certbot-dns-ovh-5.10.0-dist \
  /nix/store/80r9sg5ip5sf0bx25dih2fgn6x8zqj0s-python3.13-certbot-dns-ovh-5.10.0 \
  /nix/store/nxnxxjpmqb4dmkpyv78720s46y7azm82-python3.14-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/5bjnwsmmfv0z0q4gxac3cqhn8vgrgxnj-python3.13-certbot-nginx-5.10.0-dist \
  /nix/store/i3i12zjawb3gl7vs5gzbi26rnvlvm8kq-python3.14-python-gammu-3.5.1-dist \
  /nix/store/0nr279dyy8xwcilh25vfrzac2z40ivab-python3.14-certbot-dns-route53-5.10.0-dist \
  /nix/store/07wsbhb3dmjm3sznyzc0sfl7nmmzwr61-python3.14-certbot-5.10.0 \
  /nix/store/jqcpbcmwflx7qhx4c5cc287i68yxr3jv-dialog-1.3-20260721
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnavcga217n4szl5x5qv0n45hqjdi3hs-python3.14-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/s0cgpvyaxjk9jg2gkl1llrklyiv4fk47-python3.14-certbot-dns-wedos-2.4 \
  /nix/store/0rk6jls6r5lj8wxqr9clcf6ndi77qapz-kabeljau-2.1.0 \
  /nix/store/j26c59kjsg65l6bamfsr97szjqjk6dnv-python3.13-certbot-dns-route53-5.10.0 \
  /nix/store/36p0f2mxqr5gk2mn2r3mqm1k48jqkyz6-python3.13-certbot-dns-wedos-2.4-dist \
  /nix/store/6z5apf75dgc9c97nplvbmw96yj28ipyc-certbot-with-plugins-5.10.0 \
  /nix/store/k5yylpkf1674aj30mgdqi22fn34yzq6f-python3.13-certbot-dns-route53-5.10.0-dist \
  /nix/store/wknhnfdhbq9zvjlvpxavbz2xkw56dqay-python3.14-certbot-5.10.0-dist \
  /nix/store/vg42q0r4krsmncgvzdmvqsnicac010r9-python3.14-certbot-dns-cloudflare-5.10.0 \
  /nix/store/ynwxlxmlq7dx5wm7f43bnd7ajqhflnqq-python3.13-certbot-dns-rfc2136-5.10.0 \
  /nix/store/axbg496q695m6zy8v095kz1n54skvy7d-python3.14-certbot-dns-route53-5.10.0-dist \
  /nix/store/vnq67vh1rf69kfqnwzfac5paf17p2xzx-python3.13-certbot-dns-wedos-2.4 \
  /nix/store/jzviq3lllj2h8036w90b9f40gc2cchfy-python3.14-certbot-dns-google-5.10.0 \
  /nix/store/j13s3wrf164jwjmjfs057bibxbmz9jdr-python3.14-certbot-dns-ovh-5.10.0-dist \
  /nix/store/lby1hwfqwmab44y2xs15v6mcis62060r-python3.13-certbot-dns-cloudflare-5.10.0-dist \
  /nix/store/2vcjcrmic2s1yhp3y62kwv39yk3a00b0-python3.13-certbot-dns-google-5.10.0 \
  /nix/store/wm91wx00hd2ywbn977vvwf1fb68wff8k-python3.14-certbot-dns-ovh-5.10.0 \
  /nix/store/1c81hfyx92qkbvq4ycq62nfx7hl113qc-python3.14-certbot-dns-route53-5.10.0 \
  /nix/store/60viwh0q1749r6rzmflbqjydvdhcyizh-python3.13-certbot-dns-google-5.10.0-dist \
  /nix/store/zai0r7971wcnjv9f3mcxp6p4zy16i4v4-python3.14-certbot-dns-inwx-3.0.3 \
  /nix/store/5rqbfakj82sp7q3vbgmb8y5xrlj90j0f-python3.14-certbot-dns-rfc2136-5.10.0 \
  /nix/store/jdv2r2v35cm5da8kbpsbywynvn6adwid-python3.13-certbot-dns-inwx-3.0.3-dist \
  /nix/store/frvg6wzg6bdb9amxjxmwim9xjlf8xbr8-python3.13-certbot-dns-ovh-5.10.0-dist \
  /nix/store/h9r8419m56fyqc4qrx4ay70m9n2lcsd6-python3.14-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/ayvxb1kb7j5hmispr57drdlwf8lh5kpr-python3.14-certbot-5.10.0 \
  /nix/store/f7vyh9v4n0a147ah05m6q3zvlk4rpg5q-debian-goodies-0.88.2 \
  /nix/store/f2rr4y7jy61sz012579jpy3ab07amm0a-python3.13-certbot-nginx-5.10.0 \
  /nix/store/22dzg0xk4z8cifcp9441p20zjl703lvq-python3.14-certbot-5.10.0 \
  /nix/store/4wwnky1qbqk89pzwv3ja4lr0wr056212-python3.13-certbot-dns-ovh-5.10.0 \
  /nix/store/jb2bkbi964macpz8di3s0v8qcf99pbw3-python3.14-certbot-nginx-5.10.0 \
  /nix/store/n675b5lw9y7zj990dpm3ywzp8clhj9pr-python3.13-certbot-dns-cloudflare-5.10.0 \
  /nix/store/9jpy9fa2xwljha329h2kv53l7q31s5jm-python3.14-certbot-dns-google-5.10.0-dist \
  /nix/store/p253m734zws5gvyq3di82bngfnlikjhb-python3.13-certbot-dns-inwx-3.0.3 \
  /nix/store/g5fxb20b8y2r3ksjw6fr87p7x5a4rsxp-python3.13-certbot-dns-rfc2136-5.10.0-dist \
  /nix/store/9iz6qpf3bppbgwrdc4cpx96l3iwk0qq1-python3.14-certbot-5.10.0-dist \
  /nix/store/ns71ia1ggnmhm9733knni674phln302y-python3.14-certbot-dns-wedos-2.4-dist \
  /nix/store/2mnsqzy5kr48i48lqyr9dzgyhfjxaqvd-python3.14-certbot-dns-inwx-3.0.3-dist \
  /nix/store/gzsvhcxkpvzbgd53ww0hqg0ajxsajz8s-python3.13-certbot-nginx-5.10.0-dist \
  /nix/store/02055hlcy1cp0g1axfifsczfdgclv6yz-python3.13-certbot-5.10.0 \
  /nix/store/k76zxir01qczpqypr8fjmq2b8qqpw5lf-python3.13-certbot-5.10.0-dist \
  /nix/store/0l59zkjir7m6d9b3j6va4wzvjf2sbl8j-python3.14-certbot-nginx-5.10.0-dist \
  /nix/store/7jzq5i7abppdh5jhcsq5kpb34g3pyd1k-dialog-1.3-20260721
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- icesl

  :white_check_mark: 28 packages built:

- debian-goodies
- dialog
- certbot
- gammu
- kabeljau
- python313Packages.certbot
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.python-gammu
- python314Packages.certbot
- python313Packages.certbot-dns-google
- python314Packages.certbot-dns-cloudflare
- python314Packages.certbot-dns-inwx
- certbot-full
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.python-gammu
- whitesur-gtk-theme
- wifish
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-rfc2136

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- debian-goodies
- dialog
- certbot
- gammu
- kabeljau
- python313Packages.certbot
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python313Packages.python-gammu
- python314Packages.certbot
- python314Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.python-gammu
- whitesur-gtk-theme
- wifish
- python314Packages.certbot-dns-ovh
- certbot-full

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- whitesur-gtk-theme

  :white_check_mark: 23 packages built:

- certbot
- certbot-full
- debian-goodies
- dialog
- kabeljau
- python313Packages.certbot
- python313Packages.certbot-dns-cloudflare
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-inwx
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- python314Packages.certbot
- python314Packages.certbot-dns-cloudflare
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-route53
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
