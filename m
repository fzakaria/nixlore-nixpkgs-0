From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.signxml: 5.1.0 -> 5.2.0
Date: Sun, 25 Oct 2026 02:55:44 +0000
Message-ID: <576279.c6392687964@nixpkgs.nixlore.dev>
In-Reply-To: <576279@nixpkgs.nixlore.dev>
References: <576279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576279#issuecomment-6392687964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576279`
Commit: [`c9f0b0ad7acc167232aea182c1900bccb28b25d1`](https://github.com/NixOS/nixpkgs/commit/c9f0b0ad7acc167232aea182c1900bccb28b25d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9f0b0ad7acc167232aea182c1900bccb28b25d1..pull/576279/head))
Merge: [`ff8de009a012bab4a845a8fdb4bbf27bbb685edb`](https://github.com/NixOS/nixpkgs/commit/ff8de009a012bab4a845a8fdb4bbf27bbb685edb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152663042/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hgv3rx7h38whxnfhcj1arwh44ivsaaxr-python3.14-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/ki31xway423bpdbk43j4md8jv7rxrjbk-python3.14-signxml-5.2.0 \
  /nix/store/mdnj2xkxw5xl80p65d1asjmyyw6g24bm-python3.13-pyhanko-0.36.2-dist \
  /nix/store/n973nn80k4y09lp5mqn951hvf2fs9yia-python3.14-roadtx-1.22.1 \
  /nix/store/8r5zdjwsyd4cq7mf24dzyw2qpdcwslcn-python3.13-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/94w4vzkmi7bqd29nnn72g4fnh2h3dnmi-python3.14-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/kyg50ak99318ysg253ja19xkga7dnybb-python3.14-roadtx-1.22.1-dist \
  /nix/store/xhya4g1ksqcxxsbb09m0s9gcllccshli-python3.13-roadtx-1.22.1-dist \
  /nix/store/rq93x91qdz9q8gwiq19qy3l784cqbqhv-pyhanko-cli-0.4.2 \
  /nix/store/sc6z4smq35fd0q2k7ahkhkpfhgpnwj4g-yubioath-flutter-7.4.2 \
  /nix/store/kx99diyazjpcr22gvwj9qjkb6c3kgf6m-python3.14-roadtools-0.0.2-dist \
  /nix/store/nbra3lzs4nzw521likn1rm90f3k4qjvq-python3.13-signxml-5.2.0-dist \
  /nix/store/wadf7sqqmk75pq2s4mf36gjdgjbsbwa7-python3.14-yubikey-manager-5.9.2-dist \
  /nix/store/h1dhqci07dn9bhx2p4zp3vzmsyn7c4y7-python3.14-pyhanko-0.36.2-dist \
  /nix/store/6zjd8hx5nfw9hmnylvkj7r60qqb4wxpx-python3.13-signxml-5.2.0 \
  /nix/store/sldn3zkqzd2xvkvdjbbwnpw723p4lsp2-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/5swkhxjfrcdpyh6bd3j5jh9khpfsvqms-python3.13-roadtools-0.0.2 \
  /nix/store/dd2liz6wx88mshygqcxj6cgipwywk765-maigret-0.6.6-dist \
  /nix/store/v5vv0a7hn9l5ydj81a9pwkpj899r1r4b-python3.13-pyhanko-0.36.2 \
  /nix/store/fk7dlic8hf8zyx55snify0817lgy07yk-maigret-0.6.6 \
  /nix/store/ppb4z7jjh9gz79wbr7r4wh3fl0460r97-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/8y5i5b05fxlv6xx2fp3ri09403fjzf5f-python3.13-roadtx-1.22.1 \
  /nix/store/pnfd2237dibvgi3ba1g3gj7qdgag0acw-python3.14-roadtools-0.0.2 \
  /nix/store/iigsv6j18yjmic60yzv42rshf4dz5wvh-python3.14-pyhanko-0.36.2 \
  /nix/store/1bqmmq27kxin8nh4z97fww6sqs58i0xg-python3.13-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/3fpzfvbys5yj4jajqsbp917g8fdil7gp-python3.14-roadtools-0.0.2 \
  /nix/store/z8npkk041f57m7ymck0b1j5bfkw3mwka-yubioath-flutter-7.4.2-pubcache \
  /nix/store/fprg0qjy5mz5xls36am7xbr1qxiza8qn-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/cfsr6dp68b7xg5a0aqpsqfhzj6167y7g-pyhanko-cli-0.4.2-dist \
  /nix/store/0bmy4nblsz0ipjlrx5hv6jg7hj903w67-yubioath-flutter-7.4.2-debug \
  /nix/store/29bd4wqw8slrpw694s92lhb9gp5j9raq-gen-oath-safe-0.11.0 \
  /nix/store/yga6q7b6vnknvbspil97ms101dd2ld0x-python3.14-yubikey-manager-5.9.2 \
  /nix/store/1ix9isrpxyg287628nj0p0dzjm55sc71-python3.13-roadtools-0.0.2-dist \
  /nix/store/bwldc5bik7mfs241n6j8nl3w7ih3qgbj-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/n0mw8rb7ns4x3fcnkripbgjcjkn1ygds-gam-7.43.04-dist \
  /nix/store/7nkqccx87z9n618dfdvq337z7cmmcj5x-python3.14-roadtools-0.0.2-dist \
  /nix/store/z4kkqdvrlkibypxgk7q6cb4q9dgsnhg2-python3.14-signxml-5.2.0-dist \
  /nix/store/bz1qc5i7nxvrlnf0y0gl2hmh6ic46f1c-gam-7.43.04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/59jdgy5czmh60ighmp72s1df9crpympy-gen-oath-safe-0.11.0 \
  /nix/store/2p701cnkik7i03ij07vssw3zcwpajpgy-python3.14-roadtx-1.22.1-dist \
  /nix/store/w40f0075ipgpykhbbkqrpghkk6vfc2qi-python3.13-roadtx-1.22.1-dist \
  /nix/store/0di22fyb1hq546ppmld3a52q04xzylky-python3.14-roadtools-0.0.2-dist \
  /nix/store/5bc54247nc7jfx4r2lh2x7cqbfhvdl9q-python3.13-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/fj9lzr57c3p1cmyygwfqwwfkwa0hfckk-python3.14-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/5pmv18cx5i2rl92b0g3jj1z41lka94yb-python3.14-roadtools-0.0.2-dist \
  /nix/store/z3w63zzx8mm4jadbkzgksc6as8hdcs87-python3.14-yubikey-manager-5.9.2 \
  /nix/store/wl3rn8fp3drrdk4zkyv7nirinlsd4czn-python3.13-roadtools-0.0.2-dist \
  /nix/store/6vq5q9p2k7y4afxy2ai23j2bc1xa6a56-maigret-0.6.6-dist \
  /nix/store/5bc6d0iay9lmv77r6nyxx6nc1v15fr6k-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/ksip0rhjnhbcmnb4qybpq760lfjdx2p3-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/hmw56li5cm0kvja1xpavnap3jpd2a8hf-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/r1c57sn21rxknp252mhrx6p4sx320krs-python3.14-pyhanko-0.36.2-dist \
  /nix/store/4zc2lz2whzldq0pw6wl8hzpxw08wsw6j-yubioath-flutter-7.4.2-pubcache \
  /nix/store/12v2ss0v55fwlc8rl1p57nswx7xjl9yr-python3.13-signxml-5.2.0 \
  /nix/store/6zzdcmqrl113w3260xjybwj3y5yfdd7i-python3.14-signxml-5.2.0-dist \
  /nix/store/r6cc1c0a5klqp32kryxwqll6in7p9vw5-python3.14-yubikey-manager-5.9.2-dist \
  /nix/store/1clklxy58shn5arvhp3hfg6nw1i6r46x-python3.13-roadtx-1.22.1 \
  /nix/store/8lrs04qg9bsh2626dx8hgrbrap9mny28-maigret-0.6.6 \
  /nix/store/j6r8iz4vycbccskz0cmdl95mbj1vyk33-python3.13-pyhanko-0.36.2-dist \
  /nix/store/sp52f2057ndiq4y1lvqh2cwfzb62xx6m-python3.13-signxml-5.2.0-dist \
  /nix/store/wwraakxpscq2hr3fyizs635gs2l9wx69-python3.13-pyhanko-0.36.2 \
  /nix/store/f7wwpfydibrwa22mg77q54hgd6kylbs0-python3.13-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/cwigjvwhyga0fawd818401y492qkmzv5-python3.14-roadtx-1.22.1 \
  /nix/store/agpfm96w3kwlw1bz141ap21w8schwvqc-python3.13-roadtools-0.0.2 \
  /nix/store/fqb28l277fv7sn24sk54dikr5a343m54-python3.14-signxml-5.2.0 \
  /nix/store/s700mjv3d1cfp12rcdbbzrv4qzh7hpn2-python3.14-roadtools-0.0.2 \
  /nix/store/3agns065s6kspfs4k3czfwa8amrlk734-gam-7.43.04-dist \
  /nix/store/iz7y1nl5zppnvz5c1i6k3pvz3gy32w9x-yubioath-flutter-7.4.2-debug \
  /nix/store/v78dzpfw7r49rjpv8kbgd4lhz7n0rjy7-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/bm8n3bq5n834l56r0jmlwa9n1g83c73x-python3.14-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/j4dq4hgzbc76npmd8kvfk90dvd08iim2-gam-7.43.04 \
  /nix/store/qacj6cxpy0yvdbbmmi2i653lca373f6d-python3.14-pyhanko-0.36.2 \
  /nix/store/j8pdfngbplzb76kzpzmcll160xj6vjiv-pyhanko-cli-0.4.2 \
  /nix/store/60lfv60a8iag8b4g3fw8ac8g13p8h7mh-python3.14-roadtools-0.0.2 \
  /nix/store/60lwq6qbx83llq3djw7iwcwd69ny95nj-yubioath-flutter-7.4.2 \
  /nix/store/frh9n4xxhyk65d5ccriynj7w1ixiafj4-pyhanko-cli-0.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmjdgjrsmsdymn7ziyrll1v6mb041bp0-python3.13-signxml-5.2.0 \
  /nix/store/9if2azbwm4vily3bb6x06ldm8755lpjc-python3.14-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/vqrf393js31zrarvkdzjy2qa3xh19g5h-python3.14-roadtools-0.0.2-dist \
  /nix/store/4sbg2qhnsvrwhc859101zgjcd7vgrpjj-python3.13-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/nd707g4rjm06jlh0mn4hlxdhksmlm0mv-python3.13-python-pskc-1.4-unstable-2026-07-18-dist \
  /nix/store/9lnnf0vys1dx8vxih415vlxf8p85z8hf-python3.14-signxml-5.2.0 \
  /nix/store/6h1dg3p921cm1rraxyhbm9z22yzqmhmw-python3.14-python-pskc-1.4-unstable-2026-07-18 \
  /nix/store/2dp0gpixx22xar9qnf9mi1804hm7anxx-python3.14-signxml-5.2.0-dist \
  /nix/store/nl2l04l3g51ahllvf7y7cnv2mc7b3d68-gam-7.43.04-dist \
  /nix/store/y0i7d6p995h8svjjn2msxphhgkh514nn-python3.14-yubikey-manager-5.9.2-dist \
  /nix/store/l9n7bfz42dgqky4rhjf0zimmnqy8r46w-gen-oath-safe-0.11.0 \
  /nix/store/3qb3frb8q4pgp3fksvjn0s8pj0nppsjx-python3.14-roadtools-0.0.2-dist \
  /nix/store/kpf32r5dpizivqc330a4g0jagi10i34y-python3.13-roadtools-0.0.2-dist \
  /nix/store/x6805rx2p8yjcqjmh15f3b1q1iaicxcl-python3.14-roadtools-0.0.2 \
  /nix/store/b6nmxhkvhf45kj7y55h3d893l8khqfav-python3.13-roadtx-1.22.1-dist \
  /nix/store/d0xgivkknsgg02am0vdbxc8psrlxsikp-python3.13-roadtools-0.0.2 \
  /nix/store/k6fqx0pgn90nk9x0hyldpb96z908zxy8-python3.13-signxml-5.2.0-dist \
  /nix/store/1khczgnzmjh89z8f8ma81nqx7bqbz8az-python3.13-roadtx-1.22.1 \
  /nix/store/kqv05n8173z9mbhmiiz52s8agwxfjlxb-python3.14-roadtools-0.0.2 \
  /nix/store/4792sxj7vsk0kbjq2c66386a7kda4ivd-python3.14-roadtx-1.22.1 \
  /nix/store/y5jnaa828gx9rh1k52zd84z887a8j98p-python3.14-roadtx-1.22.1-dist \
  /nix/store/l8fvlmviqvlkjzk19lwmxq6aby30nsjh-gam-7.43.04 \
  /nix/store/am0f1k538zph1hikjxwpnn1zsm89526n-python3.14-yubikey-manager-5.9.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 19 packages built:

- gen-oath-safe
- pyhanko-cli
- gam
- python313Packages.python-pskc
- python313Packages.pyhanko
- python313Packages.roadtx
- python313Packages.signxml
- python313Packages.roadtools
- python314Packages.pyhanko
- python314Packages.python-pskc
- python313Packages.xhtml2pdf
- python314Packages.roadtx
- python314Packages.signxml
- python314Packages.roadtools
- roadtools
- python314Packages.xhtml2pdf
- yubikey-manager
- maigret
- yubioath-flutter

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 19 packages built:

- gen-oath-safe
- pyhanko-cli
- gam
- python313Packages.python-pskc
- python313Packages.pyhanko
- python313Packages.roadtx
- python313Packages.signxml
- python313Packages.roadtools
- python314Packages.pyhanko
- python314Packages.python-pskc
- python314Packages.roadtools
- python314Packages.roadtx
- python314Packages.signxml
- python313Packages.xhtml2pdf
- roadtools
- python314Packages.xhtml2pdf
- yubikey-manager
- maigret
- yubioath-flutter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- gam
- gen-oath-safe
- python313Packages.python-pskc
- python313Packages.roadtools
- python313Packages.roadtx
- python313Packages.signxml
- python314Packages.python-pskc
- python314Packages.roadtools
- python314Packages.roadtx
- python314Packages.signxml
- roadtools
- yubikey-manager
