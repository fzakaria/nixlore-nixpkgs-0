From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py7zr: 1.1.3 -> 1.1.4
Date: Tue, 20 Oct 2026 13:23:28 +0000
Message-ID: <573591.c6291882426@nixpkgs.nixlore.dev>
In-Reply-To: <573591@nixpkgs.nixlore.dev>
References: <573591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573591#issuecomment-6291882426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573591`
Commit: [`8bc91c8d9bca431499e8464de00d8e5b9dd07c9c`](https://github.com/NixOS/nixpkgs/commit/8bc91c8d9bca431499e8464de00d8e5b9dd07c9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bc91c8d9bca431499e8464de00d8e5b9dd07c9c..pull/573591/head))
Merge: [`c70d5eed87b3c42e84d645ea4581c6f0f1496ee6`](https://github.com/NixOS/nixpkgs/commit/c70d5eed87b3c42e84d645ea4581c6f0f1496ee6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39418245745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4ljm20c9bw5x3v87jk4d9k6invjmg2i-python3.13-graphtage-0.3.1 \
  /nix/store/6f7wza9zdq4x547la343lxmrfnlbhw61-gamma-launcher-3.1 \
  /nix/store/1zq0ba8m4jiwlvwim3ifnn3f32j5c6py-python3.13-comicapi-3.2.0 \
  /nix/store/0pphmdj3sglj6r71fjd907ihd32xwzhy-aqtinstall-3.3.0-dist \
  /nix/store/jpbq86drl794a750cw53s1ip0hbwakgv-python3.14-beets-importreplace-0.3 \
  /nix/store/hcyr3aam8sjxqd6pv47f67p9jisw48rs-python3.13-beetcamp-0.24.3-dist \
  /nix/store/mjzbbfqlsl7c7rbxilpjd5llqmwlsfxb-esphome-2026.9.1 \
  /nix/store/jqh79bn6vl4ly57k9jizfkg986ylznpj-python3.14-beetcamp-0.24.3 \
  /nix/store/y758g6nx7h9p22828dglvq3i611pbi7k-python3.14-py7zr-1.1.4-dist \
  /nix/store/81zjaxz43xjqaywnjigsmn7dpyfmysa8-redlist-0-unstable-2026-01-30-dist \
  /nix/store/q9mvzisv1a24qrg5xbfay9ji2783c1l2-python3.13-py7zr-1.1.4-dist \
  /nix/store/cp375yfsy3vcgwf3569vc1996p3ha5j3-python3.14-beets-alternatives-0.14.5 \
  /nix/store/k9n77ckm5sbwv2h39dfba9j9d8qcnarm-python3.13-fickling-0.1.12 \
  /nix/store/ya1gwl8zyzga4nl94naf4m0bv3iargp1-esphome-2026.9.1-dist \
  /nix/store/l1wwizhbfg0ykv89h8j6z3i6a2pvjhk1-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/84y2xi9w40j8mix7hqj1lbh7a6lw24d6-python3.14-comicapi-3.2.0 \
  /nix/store/j4k2df4y8q96kc3z9b0fxcrsq2kdbx11-python3.14-beets-2.14.1-dist \
  /nix/store/xw6aq44v1x43j63kln6xgpwdblhn9w46-python3.14-beets-audible-1.6.0-dist \
  /nix/store/mj4k9xx835ydqvvbmk0jniddkdnxw5pp-dumpyara-1.1.0-dist \
  /nix/store/a68wp8f6xjcwlhpgmfvxrbyh5qri8izp-calibre-web-0.6.27-dist \
  /nix/store/h7s24504ks18fkbq7i1bskw2z0j0qyas-python3.13-beetcamp-0.24.3 \
  /nix/store/1lmb8qvamkdv4rk5ssy9mhp5vpnzk14a-python3.13-beets-audible-1.6.0-dist \
  /nix/store/zzvjg0g462sm00b610f2zw0i9if81k3a-python3.14-beets-2.14.1 \
  /nix/store/4v7h04y0iphlww5dyssn6rjqynw9pqms-python3.14-beets-2.14.1-dist \
  /nix/store/rp115rr3jg396y04326fd2h9ggkkag4h-python3.13-py7zr-1.1.4 \
  /nix/store/7pgqw5qakd6mcvyccbqn2zjibxmm56za-python3.14-comicapi-3.2.0-dist \
  /nix/store/s96a592vxxjpyiw0gzsqxq69ls8jsdqs-esphome-device-builder-1.24.0 \
  /nix/store/a6g2mqanjc96l15nf9sjklq7ycpjxn4l-python3.14-beetcamp-0.24.3-dist \
  /nix/store/6xfg00rnbhmrggbklb7d2lr8vrlaibg1-python3.13-fickling-0.1.12-dist \
  /nix/store/rr2q3a9816vvcqmhga3psz1sbimbcpzw-python3.13-beets-audible-1.6.0 \
  /nix/store/pavs7agccl3jxpkdml3w5d11m86zkx89-supergee-0-unstable-2023-11-21 \
  /nix/store/gmh56634jnjvygjjljsv6jammy63b44i-python3.14-beets-2.14.1-dist \
  /nix/store/h5vlmigc19rapz8g2nw1gw8pp9s94lwq-gamma-launcher-3.1-dist \
  /nix/store/41cblnsmkygx9bl4hq5b9vkj0vsi5j79-python3.14-py7zr-1.1.4-dist \
  /nix/store/fxdi2j0vl2ndk42p6gra74kyqn5ddfd9-dumpyara-1.1.0 \
  /nix/store/z5hn5jgmwcbkz4dxhd3fzp6bqmhbf0g2-python3.14-py7zr-1.1.4 \
  /nix/store/6mcwg8wcq05paamq847gd1yqvl2w2zd7-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/i9xz4wcfp40k7gkd041kpm77lk68m0aq-python3.13-graphtage-0.3.1-dist \
  /nix/store/b7v1nd7lhv7hn8iyq0yba0imgsllndwq-calibre-web-0.6.27 \
  /nix/store/84xgqczb88gzvvsgwwwkddfsqpyd9ggb-esphome-device-builder-1.24.0-dist \
  /nix/store/glzpmh5r7v8hg6vk0fz5pgrkm0439fzf-python3.13-beets-2.14.1 \
  /nix/store/b7yj0syhjc6a0hbv445v4ilw4wdwd3p6-python3.13-beets-2.14.1 \
  /nix/store/3krb0klrcr3lxa1vxh967m9g2d9ww5f9-python3.14-beets-ytimport-1.13.0 \
  /nix/store/bwaq4kfka3gl5qync4p435ma5brs1m7v-aurral-2.10.0 \
  /nix/store/d4fxgk4qm214syfd9im78y4yvxsa8k84-redlist-0-unstable-2026-01-30 \
  /nix/store/sc45cslgn5wjd53nbjcmrrh20bjvcwh3-python3.14-beets-2.14.1 \
  /nix/store/7wjz44d1x7099nv3k4mpw60k3r8f21l0-python3.13-beets-ytimport-1.13.0 \
  /nix/store/r028jfy8q33mhfngivfmmkp4ff70y7jw-crosspatch-1.1.5 \
  /nix/store/klbqh00bazwg0md8r1dvk0h6n1g4klhx-python3.14-py7zr-1.1.4 \
  /nix/store/zjz48swr3na87cb8cxwajasg0zh1kh31-python3.13-beets-2.14.1-dist \
  /nix/store/ncrdnxzmgd4wp2k5h0fj0jp54clhc1jj-python3.14-beets-2.14.1 \
  /nix/store/njppq81dbnmsrywywx3n48d4kid3awxq-python3.14-beets-importreplace-0.3-dist \
  /nix/store/z4cfxfgfp319f21qih08h9sk7jipy6lq-python3.13-beets-2.14.1-dist \
  /nix/store/h6l3y7g1y5v87fj0cvxwdaas3i5ryyaw-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/4fahil8nafh0zm8aq2hkyalbygr8k7l9-aqtinstall-3.3.0 \
  /nix/store/m7gzr2656dhkz5cm3wbxdmbyyvfk0sql-python3.14-beets-2.14.1-dist \
  /nix/store/x0z9kgmlc1k7mka14w88dfwj2p160y97-python3.14-beets-2.14.1 \
  /nix/store/kr22f1ppc9ai7g9hyz2i367nyndpcjg0-python3.14-beets-audible-1.6.0 \
  /nix/store/0m2hphw0052rrvygpc2mss7phc82h6z9-python3.13-comicapi-3.2.0-dist \
  /nix/store/1761178yih24par8xcfavaymcxvrz2sf-python3.13-beets-importreplace-0.3 \
  /nix/store/38w4aijq9fbvww37wkynq6glqank8pmc-python3.13-beets-importreplace-0.3-dist \
  /nix/store/jfppancnjdamzpm1x9qsgpv2zp6vc8w9-python3.13-beets-alternatives-0.14.5 \
  /nix/store/rgggjarb45nb3ldpk0lknrkzrp5nyvvn-python3.13-beets-ytimport-1.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g76f7iax7fnj5pv8qkgnkidrii99ghlz-supergee-0-unstable-2023-11-21 \
  /nix/store/zr7jfsvs2n343csn2hcqi797q0lyr9f1-python3.14-beets-2.14.1-dist \
  /nix/store/9nw6q1nkv8anmjl57fn4hmjpv9wcpp4q-python3.14-beets-alternatives-0.14.5 \
  /nix/store/gifinilq68zsb06pbg56r7gywcy5i9qk-python3.13-comicapi-3.2.0-dist \
  /nix/store/pk541dg8dk11d3ckq2r94n82781z5slv-python3.14-beets-2.14.1 \
  /nix/store/5w5s1azdwhc5fmqbgdpxl1m1wc73hcc4-gamma-launcher-3.1 \
  /nix/store/2krykjj6z2xslsp4z0pyjw120g037kxx-esphome-device-builder-1.24.0 \
  /nix/store/sfblz1hx6jj6jfibn58ligv6fci9r36r-python3.13-graphtage-0.3.1 \
  /nix/store/wikcplvawdhg31h75p2nk0blr35vwmjx-aqtinstall-3.3.0-dist \
  /nix/store/c16gzish20w6nsia60a5n219l9js55vc-redlist-0-unstable-2026-01-30-dist \
  /nix/store/ia740sns20ki14lmqyn5p5xjjnwqy83p-dumpyara-1.1.0-dist \
  /nix/store/535937p46sj8q0w4317m56jw0n9nvwrc-python3.13-beets-2.14.1-dist \
  /nix/store/gfni1yx7jkz1x6v59dpvrkwdg1za5l6h-aqtinstall-3.3.0 \
  /nix/store/rbsslwib7nhn2v0xk18vvsxmmrp8wxq4-calibre-web-0.6.27-dist \
  /nix/store/s7fa1d93k8z0d01zv69092j0d0jz7wis-python3.14-beets-importreplace-0.3-dist \
  /nix/store/2l1s4ssk8dmha7m4ahbkcx3svyw7clpp-crosspatch-1.1.5 \
  /nix/store/b0ss1qw15vsy3a7qkfsnjvm8nijl4wgn-esphome-device-builder-1.24.0-dist \
  /nix/store/ph8digmd21wdyb8mzpm82rws1b6cl0q5-python3.14-beets-2.14.1-dist \
  /nix/store/bk3dy0a3wrapl8nwgixfrwz5g48yi9zn-dumpyara-1.1.0 \
  /nix/store/m276kwq0dwsk2f4hdds3zprgcw4vwv5m-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/4xqx52nkm3lpwqajg1jq1nf2p5vi7rmj-python3.14-py7zr-1.1.4 \
  /nix/store/nxswc802gn13i79faw66zjmfy4qg0lfx-python3.13-beets-2.14.1 \
  /nix/store/m51qpy1wg7pxspxndg858zc9skmwxrlx-python3.14-beetcamp-0.24.3 \
  /nix/store/z84a4cij6ypr4cyqv58r45yzw3mrs3n9-python3.14-comicapi-3.2.0 \
  /nix/store/pwsz1vq3h8ac7dbzsl08qxqmb9kr69w5-aurral-2.10.0 \
  /nix/store/x685i9sw612m74r2p9jzcdf1i5c9zibf-python3.13-graphtage-0.3.1-dist \
  /nix/store/w4rfd3qh9k03cg90amsbhlsb95phxijl-python3.13-beetcamp-0.24.3 \
  /nix/store/4x62yz64ag3sz9dja5mwy6h046f5j4ar-python3.14-beets-2.14.1-dist \
  /nix/store/5dhw1vl8qzp8a67i9gahzcs991c503vr-python3.14-comicapi-3.2.0-dist \
  /nix/store/piyrvkq8nvllkaaz7jiy1diq08lcsdy7-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/0gin3i1rzv7qv5m1dz50q79ggmjcvn27-python3.14-py7zr-1.1.4 \
  /nix/store/6ign0hlf9r91ddz8b7j6mf39f9vkyny9-python3.13-fickling-0.1.12 \
  /nix/store/dpzgn93scbpfs8wmmklvl04f990wdjkd-python3.13-beetcamp-0.24.3-dist \
  /nix/store/3smfyhv73xj67w6h7h0kgwbrk447wi5r-calibre-web-0.6.27 \
  /nix/store/0618qwkliwiddvj3j0byf9plzmpwf68n-esphome-2026.9.1-dist \
  /nix/store/r1h9v28wknzjpak4xv1bq2rw4rncrpy9-python3.14-beets-2.14.1 \
  /nix/store/xpg4pv1bjap60ppg9wnxdm2sc6afqpmh-python3.13-beets-audible-1.6.0-dist \
  /nix/store/szgppl2xk6982pk3g2l3xgbsycrmxnr8-python3.13-py7zr-1.1.4 \
  /nix/store/r0x8w38cdli3186nv0jhfk4g8m0vqxgp-gamma-launcher-3.1-dist \
  /nix/store/j1616kismf9ydadplbh5qy7mfxyk417f-python3.14-beetcamp-0.24.3-dist \
  /nix/store/4ybfzgsgk35jpanhxm1c11div741j4dl-python3.14-beets-2.14.1 \
  /nix/store/4v4gwk0pifc6qwy6dd7wwbkvn7ipwb13-python3.14-beets-ytimport-1.13.0 \
  /nix/store/y9ig4ykvr1xfs31xkkkr2y8bad2kp523-python3.14-py7zr-1.1.4-dist \
  /nix/store/gyamar7qdpfdl2xfbqiq928z3vllfr33-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/n0fh91klarlzsih37ll3xk74ipakivjj-python3.14-beets-importreplace-0.3 \
  /nix/store/rc5djmj27r1fqzmffygfa7njwhip1km3-python3.14-beets-audible-1.6.0 \
  /nix/store/zsbmfh50h15kqmf3y43z6kv5aa8b1hrh-python3.13-beets-ytimport-1.13.0 \
  /nix/store/5jybyzip2xz7ip4sh951p7l6323gfxn1-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/rqjbhk55lpdbh26fk42b73w7vgh6pbvi-python3.13-py7zr-1.1.4-dist \
  /nix/store/irs439x7p41wnkxp8vb4l4h9yha12dsy-python3.13-beets-audible-1.6.0 \
  /nix/store/6zyqh399c2rs4zg31v7vqhn1i8naf6v8-python3.14-beets-2.14.1 \
  /nix/store/00bq6pq9b85qipywmnk4ad4hj1nzgj5g-python3.14-beets-2.14.1-dist \
  /nix/store/m2nrsf8s40yaabnrais9zmw8xlp90vzs-python3.13-beets-importreplace-0.3 \
  /nix/store/zi0kw9kk07q0ybv1ajxwxprcdnlyl9zj-redlist-0-unstable-2026-01-30 \
  /nix/store/d9015s5ar97wxadrr90850z4vzbzznlv-python3.13-beets-2.14.1 \
  /nix/store/9k4qfp21pjrw166k6wf12sn44fzm9gh1-python3.13-beets-alternatives-0.14.5 \
  /nix/store/qly0qjwcysa9i926k7h7zlkag1y01ws2-python3.14-py7zr-1.1.4-dist \
  /nix/store/gxp816fwn59a7548hq98c4bkakggmy7w-python3.13-beets-importreplace-0.3-dist \
  /nix/store/p5117g712labhxcx47xj3p3acwrgp18m-python3.13-beets-2.14.1-dist \
  /nix/store/q16g27z44bvsivbpfy7lzhl6j8715vcg-python3.13-fickling-0.1.12-dist \
  /nix/store/qv9r62v2i5j4khzsh36zvcfhypmxlbc8-python3.14-beets-audible-1.6.0-dist \
  /nix/store/l464w6fp85issqmic9qwsz8gbq0zyr8k-python3.13-comicapi-3.2.0 \
  /nix/store/zqv8lggyhsflw4m4gh27kwp1kd1r46y5-esphome-2026.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 33 packages built:

- aqtinstall
- beets-minimal
- calibre-web
- beets
- dumpyara
- aurral
- crosspatch
- gamma-launcher
- py7zr
- esphome
- python313Packages.beets
- python313Packages.beetcamp
- python313Packages.beets-audible
- python313Packages.beets-alternatives
- python313Packages.beets-minimal
- python313Packages.beets-importreplace
- python313Packages.comicapi
- python313Packages.beets-ytimport
- python313Packages.fickling
- python313Packages.py7zr
- python313Packages.graphtage
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.comicapi
- python314Packages.py7zr
- redlist
- esphome-device-builder
- python314Packages.beetcamp
- supergee

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- aqtinstall
- beets-minimal
- calibre-web
- beets
- dumpyara
- crosspatch
- aurral
- gamma-launcher
- py7zr
- esphome
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.comicapi
- python313Packages.beets
- python313Packages.fickling
- python313Packages.py7zr
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.comicapi
- python314Packages.py7zr
- redlist
- supergee
- python313Packages.graphtage
- esphome-device-builder

---
### `aarch64-darwin` (sandbox = true)

  :x: 28 packages failed to build:

- aqtinstall
- beets
- beets-minimal
- calibre-web
- esphome
- esphome-device-builder
- py7zr
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.comicapi
- python313Packages.fickling
- python313Packages.graphtage
- python313Packages.py7zr
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.comicapi
- python314Packages.py7zr
- redlist
