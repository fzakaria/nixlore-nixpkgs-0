From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skalibs: 2.15.1.0 -> 2.16.0.0
Date: Sun, 25 Oct 2026 09:50:10 +0000
Message-ID: <577749.c6396150016@nixpkgs.nixlore.dev>
In-Reply-To: <577749@nixpkgs.nixlore.dev>
References: <577749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577749#issuecomment-6396150016
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577749`
Commit: [`22e66b53aaea6c0402b88e49c003b476be8601df`](https://github.com/NixOS/nixpkgs/commit/22e66b53aaea6c0402b88e49c003b476be8601df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22e66b53aaea6c0402b88e49c003b476be8601df..pull/577749/head))
Merge: [`7a064eeaa53ee51d2b02c321c0f340606456caf0`](https://github.com/NixOS/nixpkgs/commit/7a064eeaa53ee51d2b02c321c0f340606456caf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40181483921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gcwb5j8jrykgz6bqf0d9fkzfnpn07bs-nsss-0.2.1.3-doc \
  /nix/store/71qazmrd7whvv0mrmdnxlwzzyyxd5gyp-s6-dns-2.4.1.3 \
  /nix/store/4j9khfyjl90xm4qf3zkzssyzw5jf0vdj-s6-dns-2.4.1.3-doc \
  /nix/store/hlxvmxfcg7fa5d1zlj8v9fw83nfv02am-utmps-0.1.3.4-dev \
  /nix/store/4vr95q8s61k3figjdfzvjpbvpw9yz3ir-fdtools-2024.12.07 \
  /nix/store/h5cwvi1g3mxnbzmqv76n53xynb8xj1ji-tipidee-0.0.8.0-bin \
  /nix/store/i8b627an92w35blfz059zm94zxip4cx7-utmps-0.1.3.4-doc \
  /nix/store/kavfd1zc4l4blb4qcrw4kg61xin94vvr-s6-dns-2.4.1.3-dev \
  /nix/store/c29acfvvps3r4ifxvqa5za5dms6f6z09-skalibs-2.16.0.0-doc \
  /nix/store/dwadlk5j8i4jli2f3ywcx3c6pzy97d5p-fdtools-2024.12.07-dev \
  /nix/store/ym5dp25n8r1fs3cyr0glsa7f6w1jxwa5-s6-dns-2.4.1.3-lib \
  /nix/store/g2b66ji1bgxpx6vwzl5n0ggqmniz8bdy-skalibs-2.16.0.0-dev \
  /nix/store/6l31jg526f1aqihadkq7pm5djma36jjp-s6-dns-2.4.1.3-bin \
  /nix/store/hl8b7wh8jw9297v0fji3rzmi69cqa4k0-s6-portable-utils-2.3.1.2 \
  /nix/store/j1mffp8iz6lj6b3rdnsa48yps976isyd-nsss-0.2.1.3-lib \
  /nix/store/x2h2xv8wm8ch023nzvjqd1mygpq3yy8p-fdtools-2024.12.07-doc \
  /nix/store/kfla7kg8d3d3j0vrxlm3mlhzmb4j3dpj-utmps-0.1.3.4-bin \
  /nix/store/n32sijxp63y633hpd4fc1zs0b0ylk54z-mdevd-0.1.8.2-bin \
  /nix/store/zd2yl9qf2nc6f5k89czlm2bkmbjsrwpb-s6-portable-utils-2.3.1.2-doc \
  /nix/store/n3a1j94yp622m84ak3rg0rinxfxjlkxq-skalibs-2.16.0.0 \
  /nix/store/dmy1rawclvbafgp43wjrymz0i1k513ys-fdtools-2024.12.07-lib \
  /nix/store/hz202s4jw1prkddx0wh3h9zwy1j2ybq3-fdtools-2024.12.07-bin \
  /nix/store/5rpa89ls0cbvkagakj5m12p9g3l1m2gj-fdtools-2024.12.07-man \
  /nix/store/47d4lsl4l5f26jcxcw1j07q92b6bnmzf-tipidee-0.0.8.0-dev \
  /nix/store/0cf6wj0jspksbl12nzj5skkd5zabyg7c-s6-portable-utils-2.3.1.2-dev \
  /nix/store/6fi9bijwhck54dyk422nlnlfpj998ql4-tipidee-0.0.8.0-lib \
  /nix/store/wj434b8bijp7sy869ndya84c5vzw15wy-mdevd-0.1.8.2 \
  /nix/store/zyg3g81hr6xf990fi4bckh86x4y7fjps-utmps-0.1.3.4-lib \
  /nix/store/zw6hqc56cj631a6x09jr5295cpv7jx9m-mdevd-0.1.8.2-doc \
  /nix/store/ykx3kcg61q4r45hxawddwbinmc7bq860-nsss-0.2.1.3-bin \
  /nix/store/k5rbzbfxjbcsawv16kxvsbv4q9d4yb2r-tipidee-0.0.8.0 \
  /nix/store/p1i7xvl6q8rw82kqk080p5fyg2rpngnc-utmps-0.1.3.4 \
  /nix/store/jzhj84dfyxb5xh7k92qf33szpkkqvng3-s6-portable-utils-2.3.1.2-man \
  /nix/store/fk02lvcqni6zl3mwprkmf4m9mpk39x7s-mdevd-0.1.8.2-dev \
  /nix/store/dyq5dsya5h4zq6hbj5h94qwaw0fzsfij-s6-portable-utils-2.3.1.2-bin \
  /nix/store/dy36pp4hdml2c94irs9dfv085cslh8fx-skalibs-2.16.0.0-lib \
  /nix/store/svjnfrcdsfqpzl397i8zmzqliclifxcc-tipidee-0.0.8.0-doc \
  /nix/store/jf9asj5lhpl89jvfg793yqji1m396bm4-nsss-0.2.1.3 \
  /nix/store/q8fkiw8v5q7i2npn1hcwrfxrj083c32f-nsss-0.2.1.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/953d0cvr2hxijw52lw8wcjs0fn4ilpf4-tipidee-0.0.8.0 \
  /nix/store/419klnqp68wyhvgxjmbhrhjid4jnl3rz-nsss-0.2.1.3-doc \
  /nix/store/dcqifvac352pq2vaswvhjvim81ww9734-tipidee-0.0.8.0-doc \
  /nix/store/aq870qfsraxwkvp4ciw4qbvhw7yknqwa-s6-portable-utils-2.3.1.2-bin \
  /nix/store/x4vv411drih3bik68war2h6rawrw5p28-s6-dns-2.4.1.3-lib \
  /nix/store/1k2x0yw33izixz8i43fcwljqaghfkpk6-s6-portable-utils-2.3.1.2-man \
  /nix/store/8b9kbvcs2wn8rz24wnm5r29lmcvaxxdg-tipidee-0.0.8.0-lib \
  /nix/store/qmhjamvyn8aya9dnmgzl1si4vbh45r7n-utmps-0.1.3.4-bin \
  /nix/store/11zm3g5h5i27sap4b4hbzi8f5wl785d0-fdtools-2024.12.07-bin \
  /nix/store/4dzvvq2vh1m2c7bypl9ah79z640gcnci-utmps-0.1.3.4-doc \
  /nix/store/xnfdylq490psk64y3sx2h68vmfq7r93a-nsss-0.2.1.3-bin \
  /nix/store/i397jgmx43wff56393z7c18m7ggcw9zx-s6-dns-2.4.1.3 \
  /nix/store/2iz0aijnyj1cl5g6ya1hqd6s5rmfdy1g-fdtools-2024.12.07 \
  /nix/store/qd7xpfzz6va8c01srkm7l5625fqf7z4x-utmps-0.1.3.4-lib \
  /nix/store/qza4dgdhm8cjmkdkl15pq4ndj0vx6d1y-mdevd-0.1.8.2-bin \
  /nix/store/rzwwzm4235dz48sivk5wwma1fy785gjk-nsss-0.2.1.3-lib \
  /nix/store/pm1zcrbmhhy9pw41f7zplww6rma7cvv8-s6-portable-utils-2.3.1.2 \
  /nix/store/2cwvr27nkx2hd98v2c4cqx0hiz37y9c0-utmps-0.1.3.4-dev \
  /nix/store/ipr00pk6b1crk9543wdw2i7qlw4kkvp6-skalibs-2.16.0.0-doc \
  /nix/store/y0jipifp5p3b4hc4x0v3b4nw50vrw3wl-fdtools-2024.12.07-man \
  /nix/store/cmywhhqj77ppy2kppqdh8hd13y3vqgmv-skalibs-2.16.0.0-dev \
  /nix/store/pr254kibkh77njgm2150fflnifkz29k2-mdevd-0.1.8.2-dev \
  /nix/store/b8xwbc0bmvb4ka2agbc9c7dw3a4f4w1k-nsss-0.2.1.3-dev \
  /nix/store/i53f0nshrzz8maqxskjmwxz4a6n1mvfd-skalibs-2.16.0.0-lib \
  /nix/store/di0ax8l8xrzrn2xsyf98wnj10hf0lqbz-tipidee-0.0.8.0-dev \
  /nix/store/xk1wiy9yp0yl5ycmh0x3ms5d3afb762w-fdtools-2024.12.07-doc \
  /nix/store/ab0s6jpilngpv2kpsg03ixjyd6lv13pm-s6-dns-2.4.1.3-bin \
  /nix/store/m904vyc7cli7k6cknbjri6kn83cf3gpf-tipidee-0.0.8.0-bin \
  /nix/store/i7mdcmsf25dz65bdk8a2r9q2qk6nfp3r-s6-portable-utils-2.3.1.2-dev \
  /nix/store/d5lbd0qcfsnq9shbp5dc7xz22y8h94xl-fdtools-2024.12.07-dev \
  /nix/store/c74hnmrb5zyf6lk29zq4fq263amn13k0-s6-portable-utils-2.3.1.2-doc \
  /nix/store/fvbghdp2661wjhv7aiz6agvn9nkk57bk-mdevd-0.1.8.2 \
  /nix/store/ij1hpv45501nzby5w0bm32xc8brd7pc4-fdtools-2024.12.07-lib \
  /nix/store/aqhf51nm941q9xr09m9avb5m0754vxxh-utmps-0.1.3.4 \
  /nix/store/rffjppfwn5w2z28vi74mclihj59ca39z-s6-dns-2.4.1.3-doc \
  /nix/store/gn42dsfdhclzdxaf6qvp7z2i2s319yp1-nsss-0.2.1.3 \
  /nix/store/c53bc5v287wy20b0fckmxiy2zk9sdl9c-skalibs-2.16.0.0 \
  /nix/store/hphavaam4g38mansdvs21xwm2l1gqydx-mdevd-0.1.8.2-doc \
  /nix/store/gihf1wi9axlsh7xp10fl9i7sxk7kj69f-s6-dns-2.4.1.3-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4d8df6qqxpzsfm067ph0ghsqlafk4h9z-s6-dns-2.4.1.3-lib \
  /nix/store/c7l1gklsdfxyrd96j98icp9ixdl88alv-utmps-0.1.3.4-lib \
  /nix/store/sq0xwygn8pknci63di71bl473gb6jspv-s6-portable-utils-2.3.1.2-dev \
  /nix/store/36wgxmhca3a0dzvyn5i32gzb8ykbbj25-nsss-0.2.1.3 \
  /nix/store/lni53pysh6vvcfx8zzsanj5j73803bx7-s6-portable-utils-2.3.1.2 \
  /nix/store/kjjnv9ngixkr0hk6vv8n3fz68acm45z0-s6-dns-2.4.1.3-bin \
  /nix/store/8jbr8np1jl117qxydcb7r4hh3ksg1p24-s6-portable-utils-2.3.1.2-doc \
  /nix/store/lp47w4zjv8rphd4c68mbx25y1mirhv37-utmps-0.1.3.4-bin \
  /nix/store/py6qpzvjsqliycz5z3j4av00jkgp8ar7-s6-dns-2.4.1.3 \
  /nix/store/yyihmc79a1mr4bkdmqn0da6wld0alyzz-skalibs-2.16.0.0-doc \
  /nix/store/zkwd1w0jgcvlscj89vfw27cpv5jk3wfi-nsss-0.2.1.3-dev \
  /nix/store/2cqcjfb9l50ph9dxplc22gnrwvp8v8r0-skalibs-2.16.0.0-dev \
  /nix/store/47vd7li2sdl1k0xip6c99ldlvlpkfjxq-nsss-0.2.1.3-doc \
  /nix/store/jq1nsv0ldsk2gkjvgmqkha6jiay5wc11-s6-dns-2.4.1.3-dev \
  /nix/store/4fgks69q5f1sgrys9ya0jpzv83c383gq-utmps-0.1.3.4-dev \
  /nix/store/qan6df2xdqg82gr1zy6g7biw1j0skxph-s6-portable-utils-2.3.1.2-man \
  /nix/store/9migqa7n9b8v3ll00kv8gx481ih9z6k2-skalibs-2.16.0.0 \
  /nix/store/97n64h5jfd05d8d4zwknzvlghkd8ljl8-s6-dns-2.4.1.3-doc \
  /nix/store/1kf0hi9z72hg9sylsnphaxjslizs00qs-utmps-0.1.3.4-doc \
  /nix/store/4wwqprk1mw4mrcc708y6yjvfr9n8jm5c-s6-portable-utils-2.3.1.2-bin \
  /nix/store/pggj4rmhxmppgynw0akz6pi8g36yxzd7-utmps-0.1.3.4 \
  /nix/store/vcznjwaj46fb5nrykixx7dqsr7giqm34-nsss-0.2.1.3-lib \
  /nix/store/gp7fcr87f2dnm093skwalrffh13nr0yh-nsss-0.2.1.3-bin \
  /nix/store/065k4mg7s6nka0v1ckda554gdbbhizy2-skalibs-2.16.0.0-lib
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- execline (skawarePackages.execline)
- s6 (skawarePackages.s6)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-rc (skawarePackages.s6-rc)
- s6-networking (skawarePackages.s6-networking)
- sequoia-chameleon-gnupg

  :white_check_mark: 8 packages built:

- nsss (skawarePackages.nsss)
- s6-dns (skawarePackages.s6-dns)
- mdevd (skawarePackages.mdevd)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- fdtools
- skalibs (skawarePackages.skalibs)
- tipidee (skawarePackages.tipidee)
- utmps (skawarePackages.utmps)

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- execline (skawarePackages.execline)
- s6 (skawarePackages.s6)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-rc (skawarePackages.s6-rc)
- s6-networking (skawarePackages.s6-networking)
- sequoia-chameleon-gnupg

  :white_check_mark: 8 packages built:

- nsss (skawarePackages.nsss)
- s6-dns (skawarePackages.s6-dns)
- fdtools
- mdevd (skawarePackages.mdevd)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- skalibs (skawarePackages.skalibs)
- tipidee (skawarePackages.tipidee)
- utmps (skawarePackages.utmps)

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- execline (skawarePackages.execline)
- s6 (skawarePackages.s6)
- s6-networking (skawarePackages.s6-networking)
- s6-rc (skawarePackages.s6-rc)
- sequoia-chameleon-gnupg

  :white_check_mark: 5 packages built:

- nsss (skawarePackages.nsss)
- s6-dns (skawarePackages.s6-dns)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- skalibs (skawarePackages.skalibs)
- utmps (skawarePackages.utmps)
