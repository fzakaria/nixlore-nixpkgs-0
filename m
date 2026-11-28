From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fix: 20250919 -> 20261126
Date: Sat, 28 Nov 2026 03:31:44 +0000
Message-ID: <594415.c7233146949@nixpkgs.nixlore.dev>
In-Reply-To: <594415@nixpkgs.nixlore.dev>
References: <594415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594415#issuecomment-7233146949
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594415`
Commit: [`c19d8bbde06a7882908ca385c60d436fbcf0727d`](https://github.com/NixOS/nixpkgs/commit/c19d8bbde06a7882908ca385c60d436fbcf0727d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c19d8bbde06a7882908ca385c60d436fbcf0727d..pull/594415/head))
Merge: [`2c976887f546d844ba8405033b5a45303e5d39ab`](https://github.com/NixOS/nixpkgs/commit/2c976887f546d844ba8405033b5a45303e5d39ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46098986274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnwxl3ryfm546kzs0ksdb0193rk7c591-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-man \
  /nix/store/igmjrwhlr7ngzrwl4kn9rxfzhs9rjnky-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07 \
  /nix/store/ps55qcbln5maz6lhm0w9r7br4l5zhwzb-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-man \
  /nix/store/r7wb5kc6gznp1p79gq2lf220mnwbq5ln-ocaml4.14.5-ocamlformat-0.26.1 \
  /nix/store/zv873vvsc2gz8251y6xrcc9bssbiyils-ocaml5.5.2-reason-react-0.17.0-doc \
  /nix/store/353gih1r7a9a637skrf980675bqrqvmq-ocaml4.14.5-ocamlformat-0.25.1-doc \
  /nix/store/wx78l7dj2yag1h4hwzk3y979m2hxpbcb-ocaml5.5.2-rtop-3.18.0 \
  /nix/store/zkn4jfkq959sj1rfi9nyyq6nrwi392vf-ocaml5.5.2-reason-3.18.0-dev \
  /nix/store/aqpiilygyrzrglgpj9ir7zls6gr9mqk4-ocaml4.14.5-ocamlformat-0.23.0-doc \
  /nix/store/swxybjq5rv87b3kpjjvx7lv2brp2h43h-ocaml4.14.5-ocamlformat-0.24.1-dev \
  /nix/store/3h89yq51x4l7cjmhm61gy482n3fg1hl0-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07 \
  /nix/store/yjr58w9a5x62l5rvl68vqpvr5d8aj5k3-ocaml4.14.5-ocamlformat-0.22.4-doc \
  /nix/store/asqph054inv9idyy1bmymik0s2cxx45l-ocaml5.5.2-fix-20261126-man \
  /nix/store/vsjgw7n131shylk8lvmciqvnrns8pfnc-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-doc \
  /nix/store/phx2ky7f5ldrlgpz962nnw11vzsnx435-ocaml4.14.5-ocamlformat-0.23.0 \
  /nix/store/7793wd244dk7ggss0x0b5vj0bwsa068k-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-doc \
  /nix/store/53iwg4n8bxc1i6xryrkygw6csbpz1sr5-ocaml4.14.5-ocamlformat-0.20.0-dev \
  /nix/store/p4bcq6da36pfxfr6d7fk75c2d2hl43cc-ocaml5.2.1-ocamlformat-0.26.2-man \
  /nix/store/53i3376hr0ngnzlv2f4752j1g2bhvg08-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-man \
  /nix/store/wm7jrylfbgp98p36rpg9j5mvl28fl59j-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07 \
  /nix/store/ysgsajpi469cxsillw0mw109i0hfhhq9-ocaml5.5.2-rebez-unstable-2019-06-20-man \
  /nix/store/524k5h5ixj2ik1n2wyli6fzbwmbps0y4-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07 \
  /nix/store/r702phl4sd7957i21f0izshhbn32nnzg-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07 \
  /nix/store/p7ag3a7wd5gi0awhnhdx9510mapd9q6v-ocaml5.5.2-ocamlformat-0.28.1-doc \
  /nix/store/zmph28y6k6bj7xi3dc9k80c64xwb8djz-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07 \
  /nix/store/djb7d8a8z8d16vs481h92ai6r9gcg4h5-ocaml5.5.2-ocamlformat-0.29.0-man \
  /nix/store/9xfqcxjb6kiyg4grjahknf28d5hnabv4-ocaml4.14.5-ocamlformat-0.25.1-man \
  /nix/store/lybxv63msmpad3lv7wmbj100w9riqysp-ocaml4.14.5-ocamlformat-0.26.0-dev \
  /nix/store/0wk0naqxjcxm87nw7cc9cpwqravf3kph-ocaml4.14.5-ocamlformat-0.20.1 \
  /nix/store/nh7a1hkaxkm846wyv6v3r6h3san8vqvr-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-dev \
  /nix/store/llbgmaj8jcfpcadyqb5hviqkqvygk9vz-ocaml4.14.5-ocamlformat-0.20.1-man \
  /nix/store/7ja7hmgz0msc8292ayqcar7dnsxj54ql-ocaml5.2.1-ocamlformat-0.26.2-dev \
  /nix/store/py7biqwc3ai6i4bxyfwspfvmw6n6cq5r-ocaml5.3.0-ocamlformat-0.27.0-man \
  /nix/store/ghcqx4zvbwl86vpn83rjrswg5fqqn0v6-ocaml5.5.2-ocamlformat-lib-0.29.0-doc \
  /nix/store/82myaagvfx3zzajvmp8ry9caylhfnn1i-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-man \
  /nix/store/3z73mjpxx8vknprfpsrji7pgn7zqj6yc-ocaml4.14.5-ocamlformat-0.20.0-doc \
  /nix/store/0h7sq0xj8pfi5alsdf981qn3wc412x2a-ocaml4.14.5-ocamlformat-0.23.0-man \
  /nix/store/als3849n6zfpihy64rxxrc79ahwh9zxw-ocaml5.5.2-console-0.1.0-unstable-2024-05-07 \
  /nix/store/0fywlmncy64fjfxa0yjkzrdkb8yk31lb-ocaml5.5.2-flex-unstable-2020-09-12-doc \
  /nix/store/cc8y3b5p956qyh9fp6z9jrvbb49ymw1p-ocaml5.5.2-flex-unstable-2020-09-12-man \
  /nix/store/al804spabgklsd52dlxj0j75q7ajn9i2-ocaml5.5.2-rebez-unstable-2019-06-20 \
  /nix/store/w7k6fs1javd2w42as2rkibpzk51bp8zf-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-doc \
  /nix/store/00v99nq1n8kynbc3m15im11q5mgk3gi9-ocaml5.5.2-flex-unstable-2020-09-12-dev \
  /nix/store/whvvqdqpjxsq7d863p19bd7lh5a32dy0-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-dev \
  /nix/store/dzn6p2y7mrhny0hywpplm1bqv0w7vj31-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-dev \
  /nix/store/bralnfccd4sgkcamknaa7lq4vqv2xks2-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-man \
  /nix/store/4r9lrymv9yz8kmhdb9hml83v0dmwc494-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-man \
  /nix/store/2cj30yw7nm4pfdn7mpqb39442gng93aa-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-doc \
  /nix/store/5kxj14c2s5bvfrh3xqh8ymhh1j7985f8-ocaml5.5.2-reperf-1.5.1 \
  /nix/store/dnkw0n9c5rw2p7k8ipfchvh1d0fwkzr5-ocaml5.4.1-fstar-2026.11.15 \
  /nix/store/cnmrypdiv3q5kh3vgz60kssjzqwkflxb-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-doc \
  /nix/store/ajk38nhrs5lickmdjwjkfc0a8yga8mzs-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-doc \
  /nix/store/9afx3q4vw0grf4591hijp5ifdwfzkify-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-man \
  /nix/store/mm965vhl5pa8i7ywrnzqdqxbfq50f6kg-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-man \
  /nix/store/ic4zkibpxb6sn51cpqc25877m1vprlmj-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-doc \
  /nix/store/wxpk4rnq89j6bznhad00rhis0xbgq61k-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07 \
  /nix/store/g8527ym8d8h9zhhp0wj6aykzhav30flw-ocaml5.5.2-ocamlformat-0.29.0 \
  /nix/store/819b82r6rlpszlmbdgnnd6dgv4y1z2cf-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-man \
  /nix/store/9qw93pd4na79mnjk1f67xdicmm7g57bq-ocaml4.14.5-ocamlformat-0.21.0-dev \
  /nix/store/65a7ghsrk23abgb3b2a5mz5gygxqyr6c-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-dev \
  /nix/store/944pf621l9345s0fhvc265y7cz0k4z77-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-man \
  /nix/store/bria7i633h81pbc5fxbnzkpqczkww5w6-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07 \
  /nix/store/4l0p2nn9wn86gbp29anvw3j9s4nan2dq-ocaml5.5.2-ocamlformat-0.29.0-dev \
  /nix/store/ja5m039ag7g4s67fycr9vpj5adarg9c1-ocaml4.14.5-ocamlformat-0.25.1-dev \
  /nix/store/3dcx2y76nq48ikdk1vnf455asnbrdn7b-ocaml5.5.2-reason-3.18.0-man \
  /nix/store/55r4q68wc2sj61hhnkfxgdap23pzmsvb-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-doc \
  /nix/store/qr15rsn95i8z8vgf5i0p9f9mw0xv60vn-ocaml4.14.5-ocamlformat-0.19.0-man \
  /nix/store/jzr2w9rjqhj183j792pycld1bd2dc6qs-ocaml5.5.2-fix-20261126-dev \
  /nix/store/cljb2ln2hrc1mv8l3hs3l1kwshgy93n2-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-man \
  /nix/store/jjb4ndz5s5yfxy2z7yyd46cbq5p1a19s-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-dev \
  /nix/store/r7d3xga2qhbqyb3vg4ydxvz3l0lsyndn-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07 \
  /nix/store/9hvp3i085vdwg7m9fi7295id65xh0bkd-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07 \
  /nix/store/9905yz7v12pq9fl6dgl1b6g1i60bgria-ocaml5.5.2-ocamlformat-0.29.0-doc \
  /nix/store/0r98w93wcflzgm1x95jcqlmf1ncqzxk1-ocaml4.14.5-ocamlformat-0.24.1 \
  /nix/store/bday5py7w4dzxbv7xnx46n1cnxnzhydj-ocaml4.14.5-ocamlformat-0.21.0-doc \
  /nix/store/zx8p0vz22qzn0xnpzrqnhkc8gjfgm55v-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07 \
  /nix/store/ph2g2rlad3iv93phm9znd43ws6dxy2ka-ocaml4.14.5-ocamlformat-0.26.0 \
  /nix/store/hbvzzs7r68snz5vifjvm6j0f3nc0dvxv-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-doc \
  /nix/store/wlyaw7dscs3m1rnl3b5cagmh5vjc86pp-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-man \
  /nix/store/sm9pyxv7c7bdqggfs16f9aiw813npzg3-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-dev \
  /nix/store/8xg1xx0hlm09bhfqkbl4j477icsgfd0g-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-dev \
  /nix/store/259yhxnjn9z4dimafnak0d5n0vyn5wdb-ocaml5.5.2-fix-20261126 \
  /nix/store/6zdzvslwmc7v8yk97kj7cbi993kkgvz9-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-doc \
  /nix/store/mllpjhfmbj23rr3j3n55776qbrwzafyi-ocaml4.14.5-ocamlformat-0.20.1-dev \
  /nix/store/79b395v68cshh4pck7qj5iwkrk15k5di-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-doc \
  /nix/store/2s46gfik6wnwcwya31k9xkrfqhbcmvwy-ocaml4.14.5-ocamlformat-0.26.1-doc \
  /nix/store/v4jq847qp10gix596damxl23bb2a9skx-ocaml4.14.5-ocamlformat-0.22.4-man \
  /nix/store/hjljir65khj5yi62abjlkwsxwpkc7sj8-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-doc \
  /nix/store/89p2690ljx8jv3axwn89khn5rh1djbpy-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-man \
  /nix/store/lvyh4jhcvwsq12yzhl3czqb9k0b1lh0i-ocaml4.14.5-ocamlformat-0.25.1 \
  /nix/store/dq5lzyd3pshdbf0jyzxwmh9wf1rrlq1p-ocaml4.14.5-ocamlformat-0.22.4 \
  /nix/store/4lp8y1b8w57nzjvpmawnvv71n541f753-ocaml4.14.5-ocamlformat-0.26.1-man \
  /nix/store/2f7gqg6px1q3zxm40jnqak8zgvq3sdy2-ocaml5.5.2-reason-3.18.0 \
  /nix/store/iajsk45w6iyvs8bxd6mxq73f4i62qqp3-ocaml4.14.5-ocamlformat-0.20.0 \
  /nix/store/5s1yhx9vli6ik3mza4299w1fh04apbvn-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07 \
  /nix/store/kcj8hnv3lfi4vsb99p3086icnfqkbjb2-ocaml5.5.2-reperf-1.5.1-doc \
  /nix/store/rdw4axj6180mv0i6ax60mx6yd2lwnskq-ocaml5.5.2-rebez-unstable-2019-06-20-dev \
  /nix/store/78asfyyhd28v555yrh84cfi5wlnijqcg-ocaml4.14.5-ocamlformat-0.21.0 \
  /nix/store/m433y2ddravv5fcjlf0qvfhdn7cd2n1b-ocaml4.14.5-ocamlformat-0.24.1-doc \
  /nix/store/aa48gqjkkka1s5yc15yc2jxcss62xiz4-ocaml4.14.5-ocamlformat-0.23.0-dev \
  /nix/store/a9zmxf8v1bzvgylqfvqc5x2p4pmb1p8z-ocaml4.14.5-ocamlformat-0.24.1-man \
  /nix/store/yqgsb3nx3m4aaichldx8ndbnz0q1n3mh-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-doc \
  /nix/store/10xkibih6q4gh3ckmqffvw3zhmygw8qf-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-dev \
  /nix/store/b42bx320p75iyj85mgj02mrcrhx18byx-ocaml4.14.5-ocamlformat-0.20.1-doc \
  /nix/store/vrgz6phhfwp0zxiz6i0ia0kn6k6194a1-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-man \
  /nix/store/cx9896psgskzsza2k62bxr19yckrw9n0-ocaml4.14.5-ocamlformat-0.19.0-doc \
  /nix/store/f2npxpsm01ikjm6yjddqwf3bdcfvmlrs-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07 \
  /nix/store/vbyc3ajl6pa5ivxczl1m6csvxnb72fnj-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-man \
  /nix/store/1qbf4w1lsazzir7pzzk3pa23qmqmspzk-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-dev \
  /nix/store/7f6b9cl83izb8fi8wsfj64ly8mv0l5h3-ocaml5.5.2-reperf-1.5.1-dev \
  /nix/store/p68psz0h0fp7jlpy8n7c0b96ndxxgw0n-ocaml5.5.2-reason-react-0.17.0-man \
  /nix/store/f9wzxz6lzs8hn57300ba3ywkaq68756z-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07 \
  /nix/store/48gzqlgsxp2vrah7lgmiahfqm264zn6x-ocaml5.5.2-rebez-unstable-2019-06-20-doc \
  /nix/store/hdr6f9nkv3cj5z8q1nw2a6c5ipflym1a-ocaml5.5.2-reperf-1.5.1-man \
  /nix/store/h3q6nf73rg6pimia89p6d1jx5i1rljkg-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-man \
  /nix/store/jf75nxsa2zqhhzf3215vmwfhcfrgqahw-ocaml5.5.2-reason-react-0.17.0 \
  /nix/store/p27lhfhdgqyqfr1zzvjqan5qsm84wlyy-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-dev \
  /nix/store/rlnhmbzqmw4hknkkkcyrlsz4w6xyv6xl-ocaml5.2.1-ocamlformat-0.26.2 \
  /nix/store/rnb3lq6a6cfdxqpy46hsk89lmrrylyps-ocaml4.14.5-ocamlformat-0.19.0-dev \
  /nix/store/28cgbvs0rfxdlns68ar68hldwg2fx7qr-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-doc \
  /nix/store/ngdd07974g13ikymclcngiqyid8j8x1i-ocaml4.14.5-ocamlformat-0.26.0-doc \
  /nix/store/5na812mwc7xkj7g67wysg4447xh48p5a-ocaml5.5.2-ocamlformat-lib-0.29.0 \
  /nix/store/8hyiwz7csnqpzri8ylm1s6q3gp2dfn9c-ocaml5.5.2-reason-react-0.17.0-dev \
  /nix/store/bmcjkpd3yqhrb98hxsk6h4ypfgh3bmzc-ocaml5.2.1-ocamlformat-0.26.2-doc \
  /nix/store/fk3h8llrysmi3sajxqq2cgr385gzm81c-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-dev \
  /nix/store/05ygaqv3lwjy7fg3yb9p739mpw53r43n-ocaml5.5.2-ocamlformat-0.28.1-man \
  /nix/store/yh9yi8chxhb46c60j1gwq8grsxyiw5s8-ocaml5.5.2-ocamlformat-lib-0.29.0-dev \
  /nix/store/70ygmdsk91c6iy1dpmd7rr3bx5rr9q99-ocaml5.3.0-ocamlformat-0.27.0-dev \
  /nix/store/g55arspjzbc280skg7j33d32jz3cyl24-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-doc \
  /nix/store/skz3q7b8694iaqln67dsidbaplwx1w6v-ocaml4.14.5-ocamlformat-0.20.0-man \
  /nix/store/pmbbww4h4178d12l3azz64800qlpqhgc-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-dev \
  /nix/store/ybaz4bx5zmrp4qkvl4g19qmvyg3zi2il-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-dev \
  /nix/store/qjj82bmlhrs03f243cwyvfcqakfljqxz-ocaml5.3.0-ocamlformat-0.27.0-doc \
  /nix/store/y47g2fbcq18nmbl0q14wndmax30sd66l-ocaml4.14.5-ocamlformat-0.21.0-man \
  /nix/store/fv7lgj2b4nbzd5dipwd7zcm909xqywnd-ocaml4.14.5-ocamlformat-0.22.4-dev \
  /nix/store/g49xcrb694bpzvm9fzb8m2yidkr3iw4b-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07 \
  /nix/store/p50ayyb43gv552fwwy48fqkfj58z39z4-ocaml4.14.5-ocamlformat-0.19.0 \
  /nix/store/q68hrl7zc1pc7m7j4597n76wrhnapv6r-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-dev \
  /nix/store/mm7va0h9wpzjqw5lidjwfz696c2xizxg-ocaml5.5.2-reason-3.18.0-doc \
  /nix/store/h6ssm1xv4wxyv3a45q7ycj1bwaffz96y-ocaml5.5.2-ocamlformat-lib-0.29.0-man \
  /nix/store/xl453d8bgck6l6zpc4h894g7dvxswjmj-ocaml4.14.5-ocamlformat-0.26.1-dev \
  /nix/store/1yhbp3wlkrixspdwdq3qlnlmjyryn5nc-ocaml4.14.5-ocamlformat-0.26.0-man \
  /nix/store/ja2j80al37bl31fyhn0pfq6czp1h2i65-ocaml5.5.2-ocamlformat-0.28.1 \
  /nix/store/mabm9c61jv5mhyk39mzwb74rkvca69bb-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-dev \
  /nix/store/22qx6f7rpzsvwwdv753qiky53klhcfq9-ocaml5.5.2-ocamlformat-0.28.1-dev \
  /nix/store/sxb3xacqz9cjh9361y3r24al8ah5aasw-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-dev \
  /nix/store/n9nzq5k6xd0b04ffq5p52vmzj7a995gw-ocaml5.5.2-fix-20261126-doc \
  /nix/store/dmzcg05d4qfj2va0z08bii4x8lrk1yam-ocaml5.5.2-flex-unstable-2020-09-12 \
  /nix/store/wyvnp0800y48xq9nn9lbw0yixqyyis0x-ocaml5.3.0-ocamlformat-0.27.0 \
  /nix/store/j2p8rvigipjmqscbl4wc2c6mga47rqj5-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s4lyjhbwpg1yxmls1yn06r49adi7xvr-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-dev \
  /nix/store/rbgix8x6xlkidcqcmc9kl1qqgh9xf8z4-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-dev \
  /nix/store/hvg55g3gj6wy80f79pvi75kh4kigm61k-ocaml5.5.2-ocamlformat-lib-0.29.0-man \
  /nix/store/d6gk9vzl7f3iby7lb426v674m6nv2g8y-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07 \
  /nix/store/1gdaf8cw0wb8d53v8l16s1mwlc8gbwrx-ocaml5.5.2-reason-3.18.0-dev \
  /nix/store/xrqdd72hzlk2fqb903kqdlzd379q4gvx-ocaml5.5.2-ocamlformat-0.28.1 \
  /nix/store/5xwscw3wp27zphgdxs42z2m7vs490anx-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-doc \
  /nix/store/gh9wvc6vi4jlipbla9slw8kqvfnlzlx6-ocaml5.5.2-reperf-1.5.1-dev \
  /nix/store/433cchzwzaigqg5dfbjrls2a2dhpzn8w-ocaml5.5.2-flex-unstable-2020-09-12-dev \
  /nix/store/jhszy24hhsmf5547ir08q56a4brnsyj3-ocaml5.5.2-fix-20261126 \
  /nix/store/wr66q3i6v16d8693qnikwdcjabmv09p1-ocaml5.3.0-ocamlformat-0.27.0-doc \
  /nix/store/vj9zklwq59x3cqbs1158q8ifwnajsr2n-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07 \
  /nix/store/myar366l0xwzhvnnbylbd624n6i6d378-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-man \
  /nix/store/ydm2knhprv8hhfnmn0p79g4cbcd4x05a-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-man \
  /nix/store/xp6w040207qfqzf6z4pdcqzk0aqnf7c6-ocaml4.14.5-ocamlformat-0.26.0-doc \
  /nix/store/cf6ljfyr4xjil7mzqrm8j5q81yf262v0-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07 \
  /nix/store/9l40jjw3mbxcvkzs2fmnm0m4xamrc50j-ocaml4.14.5-ocamlformat-0.20.1-dev \
  /nix/store/wv41jmz0770mb3p8ydrav5308hyjgs1f-ocaml5.5.2-rebez-unstable-2019-06-20-man \
  /nix/store/dlf0d2fai36qmfd3axiad9rqqh2q6w8c-ocaml5.5.2-ocamlformat-0.28.1-doc \
  /nix/store/k9ir5h693m20nypypp7jxqxgpidfsxi5-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07 \
  /nix/store/vhxsm6m3dnr0q01cdvsa04n15qrwf036-ocaml4.14.5-ocamlformat-0.26.1-doc \
  /nix/store/30wj6jgdz5rn3k6iy6nv0s3znv6qb8bv-ocaml5.5.2-reason-react-0.17.0-dev \
  /nix/store/lxg7a4da6vqgbs7ha5f07d7b79j7k0ha-ocaml4.14.5-ocamlformat-0.25.1 \
  /nix/store/hgvs7x43mdc0cmmysskhccim13qargsc-ocaml4.14.5-ocamlformat-0.21.0-dev \
  /nix/store/bkfmhy0bcdsndr2rgz21jm6xmqpqs570-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-doc \
  /nix/store/jy9rzj1iq0b9c07yslnimldc2dr6iphh-ocaml4.14.5-ocamlformat-0.25.1-doc \
  /nix/store/d8ijg0f9gbksyf877nxbnh0kqlcxbrfj-ocaml4.14.5-ocamlformat-0.26.1-dev \
  /nix/store/8kms59b1pb6h5pjrd0lq17f4vz0dlsbv-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-man \
  /nix/store/x857118yyjq37f82rj5n14mr3cdxlvw8-ocaml4.14.5-ocamlformat-0.22.4-doc \
  /nix/store/fkj8y1d9cy9xnz3aiigs3lbpqp1wmzdn-ocaml5.5.2-ocamlformat-0.29.0-man \
  /nix/store/pcrxlzn5sq0a3nbr77cpjhpi2b3kwq45-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-man \
  /nix/store/2418bss455klwgrv04p7q1na17ldydr5-ocaml5.5.2-flex-unstable-2020-09-12-doc \
  /nix/store/ain8lzywn8yzscsdp6mlwmim0zl55qli-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-dev \
  /nix/store/mxbv9v3akhva0hxsl53v4f7kxvxf6dvj-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07 \
  /nix/store/by1ds0slsj1f440nd4pvzbg1hngi4lll-ocaml5.2.1-ocamlformat-0.26.2-man \
  /nix/store/s06q8vqw293dmarbfjfhafxb29pjfm0x-ocaml5.5.2-ocamlformat-lib-0.29.0 \
  /nix/store/dqh0p18y50f5wnfbs0parwkrscdk7s7s-ocaml5.5.2-fix-20261126-doc \
  /nix/store/pc3zdqp9hwr30fphl36ylszs6q6g5p76-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07 \
  /nix/store/giw6w70bsl31zvssvs52kif729w45ss7-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-doc \
  /nix/store/4daqlr5sw65qwniy8x2qrv23yiy22f34-ocaml4.14.5-ocamlformat-0.22.4-man \
  /nix/store/a96kwsihkzdqnd7gpqj0a9rnmzg538jf-ocaml5.5.2-fix-20261126-man \
  /nix/store/ldgimcs8qdg4z9vjfh5w7h4ml50fi9h9-ocaml4.14.5-ocamlformat-0.20.0-dev \
  /nix/store/88qmc433lidq6vvb79wa2mj95q3hhrq9-ocaml5.5.2-reperf-1.5.1-doc \
  /nix/store/d248x3a111wva8vvcy5hln5c6wkcfjy4-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-man \
  /nix/store/jcr81dfmrxw30msn92bpr09g3cjy0arv-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-doc \
  /nix/store/gb9wbdzsg0708z9h05jn6wxfvcd32kmv-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-dev \
  /nix/store/nql6flyq6rfq5a6ihlg8318cbjj1v62z-ocaml5.5.2-reason-react-0.17.0-doc \
  /nix/store/mh8r2kppbrp5pxkppz4jianmpvmm3sz2-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-dev \
  /nix/store/0rq9lh8h34nqv787n7f9frm78sb29phx-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-man \
  /nix/store/6iag2sc0pwgj0zdy7p45mnfkvgwpmaq3-ocaml4.14.5-ocamlformat-0.19.0-dev \
  /nix/store/asypi82f1n51k3vw63ss4g5dd1pwqji7-ocaml4.14.5-ocamlformat-0.21.0-man \
  /nix/store/3k82iych6ivdwij4z3wcpmf86wasl3py-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07 \
  /nix/store/w0839idnxllllxvknvq5yz81yqwasr41-ocaml4.14.5-ocamlformat-0.20.1-doc \
  /nix/store/ak5hgdj261185njsd1sjan51kcqz46j1-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-man \
  /nix/store/v58waps8gbgwcyb07a9h0dznpw0d70ip-ocaml5.5.2-flex-unstable-2020-09-12-man \
  /nix/store/ya0ky90k7snb6pwq588kyh3hyx57df2a-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-man \
  /nix/store/magw52xfglhbd7w5zy2ws9308x5w23g8-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-doc \
  /nix/store/kdkc4xqfkw6hkyfhmdgjifjgs4pg760w-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-dev \
  /nix/store/75drnkc2vlwax98cbfbk4h18s3lzq63b-ocaml5.5.2-ocamlformat-lib-0.29.0-doc \
  /nix/store/ik969q7ssdjm4b0lr61408ravngcs6qv-ocaml4.14.5-ocamlformat-0.26.1-man \
  /nix/store/x6swhv3jl14sx28w3rzd698snmai28ic-ocaml5.5.2-flex-unstable-2020-09-12 \
  /nix/store/31gylf6cqhspb3vq7krmr32imb1khjl8-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-doc \
  /nix/store/rbgghn49scpn6605chz9jv4lp864cafg-ocaml4.14.5-ocamlformat-0.26.0-man \
  /nix/store/70559pr4srsasying8bhqczfgp29b03b-ocaml5.3.0-ocamlformat-0.27.0-dev \
  /nix/store/3dv433sw5pphxq5pq1fa6yl2gwmyyc9q-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07 \
  /nix/store/hld7js6q6bpvkfr8srlmjpxk5rpgijq1-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07 \
  /nix/store/1qwnjb8zvz1i0c6ca6b0c37qm9cjwlav-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-doc \
  /nix/store/g2kz3n6hphxqxcyqfj1sdjysvv0dy1cy-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-doc \
  /nix/store/aq8nrcawd3ic3gcp2pws7679kn7b0q0m-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-dev \
  /nix/store/kzxx1zyqss4nz09vjqgsiilzi1jznngy-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-dev \
  /nix/store/qgk2j0vs1n1ifzld1cnpm7dhp197shns-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-doc \
  /nix/store/srbvk9gaj3jmwwichn5sqrdllnqb2p57-ocaml4.14.5-ocamlformat-0.24.1-dev \
  /nix/store/nsfladrg5i2ahgcn7bqbba5dfsnmmgm1-ocaml5.5.2-reperf-1.5.1 \
  /nix/store/fjdpjxky5in644ilqmn4iqjzgzygk5v1-ocaml5.5.2-reason-react-0.17.0 \
  /nix/store/lsqdr75rlsbvhbapqaw5jkwivqcbdzg1-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-dev \
  /nix/store/yj3a6sbbj8nsjfx8fcb59875rfnhbxib-ocaml5.2.1-ocamlformat-0.26.2-dev \
  /nix/store/0bfma8g65jg790y2sci4j8q8pnwfqkng-ocaml5.5.2-ocamlformat-0.29.0 \
  /nix/store/615q8alspy9w9bngxyids7qfxfcazm6b-ocaml4.14.5-ocamlformat-0.20.1 \
  /nix/store/pcmyy2yws59b8fi2ia42c06w6syql1q4-ocaml5.5.2-ocamlformat-lib-0.29.0-dev \
  /nix/store/yrbyvmxm0jd3616hczmy35aqi9pl22c3-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07 \
  /nix/store/3d3r6r9ll9wn0gvylaadhhrk94ph8zw8-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-man \
  /nix/store/79x9n4ywkb1v5fdjbwd6bhvv2lrs2ypx-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-man \
  /nix/store/my2grdj7j98wmv0mkmxc12mgrfsfiynp-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-dev \
  /nix/store/63iz1jnj7p3wavmgr7faw0k7b8figq63-ocaml5.2.1-ocamlformat-0.26.2 \
  /nix/store/vlwjw4d19wx8hhrj04fhdq89hpfpfag4-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-doc \
  /nix/store/b71capr5ncb02kq76vmjdnhbqv046il3-ocaml5.5.2-fix-20261126-dev \
  /nix/store/5pvr64ykyrp18bz09c0g7vdg9l2qmm2v-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-doc \
  /nix/store/2rk51gx2748f9ijznp5931nvf7gldaas-ocaml4.14.5-ocamlformat-0.23.0-dev \
  /nix/store/yf9gsf46miabrkyxc1ky0cldz2z9mpys-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07 \
  /nix/store/y06q4jkqp6ap0kdgzn7bxh3zkm8g92ix-ocaml4.14.5-ocamlformat-0.19.0-doc \
  /nix/store/bb4indhygscnm1h6pif7yb5y56qx539i-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-doc \
  /nix/store/7hjqcqv7mkaim7vgd91a2583hn88l3zy-ocaml5.2.1-ocamlformat-0.26.2-doc \
  /nix/store/hpdyw6hzlbga9z2054g6xm1awc4vygnx-ocaml5.5.2-rebez-unstable-2019-06-20-dev \
  /nix/store/652nm78iq87p2s7k37dqh37y0znyz1y2-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07 \
  /nix/store/kr8bqap0z8q8zgaw7xaak4x7m93z90hl-ocaml4.14.5-ocamlformat-0.24.1 \
  /nix/store/00l80qn1fv6rswkiirc4z7mdfznkajzq-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07 \
  /nix/store/pwhy4sm00c0q8cp1h93fc99i3lvd4w9v-ocaml4.14.5-ocamlformat-0.24.1-doc \
  /nix/store/d1s898byvf0pxbmailgazhh0b5w1n8r9-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-dev \
  /nix/store/wm0a90sc1967q5hzibfvz6x50chjdzix-ocaml5.3.0-ocamlformat-0.27.0 \
  /nix/store/lhyvnzsal2bzf1gid9nzk25i34y76q8p-ocaml4.14.5-ocamlformat-0.26.0-dev \
  /nix/store/n68qqyyvl5g4d7dn6pl9lqjkl2lfs8wb-ocaml4.14.5-ocamlformat-0.26.1 \
  /nix/store/wk6a1jjk1dw5zg7cga77yazpvwnjnfhz-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-dev \
  /nix/store/qs59r8xgv2h9ygmh0y29anfwvy758hrr-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-doc \
  /nix/store/zwgijq7zakry325wfqhpp9h6xz7plck4-ocaml5.5.2-ocamlformat-0.28.1-man \
  /nix/store/c6cr81v5k35jhfv29plfp8ph2mi0xv99-ocaml5.5.2-ocamlformat-0.29.0-doc \
  /nix/store/dwdjnimhaw0ak9kd93h01q72xdznx59b-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-man \
  /nix/store/d0bd3yy4gs2sym6cx2hnn2hdbi7562s6-ocaml5.5.2-reason-3.18.0-doc \
  /nix/store/nvalj7dk55v8z4ql6qrw02w9vzvmk4ib-ocaml4.14.5-ocamlformat-0.25.1-man \
  /nix/store/kc8acpr9ywsx943vjd2184bz1fg90cv6-ocaml5.3.0-ocamlformat-0.27.0-man \
  /nix/store/9ajr26fn07dqp5jphml4pzaaj7hj30f5-ocaml5.5.2-ocamlformat-0.28.1-dev \
  /nix/store/lf31r3vag7fzzqjpz3b7wl72aswmrq8v-ocaml4.14.5-ocamlformat-0.23.0 \
  /nix/store/hkww8r87g6vn0cad4v7bahdv7lhs7n0m-ocaml4.14.5-ocamlformat-0.20.0-doc \
  /nix/store/w2fkma927p0ly3sb3rsgddg2sxib9fyp-ocaml4.14.5-ocamlformat-0.20.1-man \
  /nix/store/d0iiqzfdgrspdahww8j3vbszxd2hm9hj-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-man \
  /nix/store/axg5wx26lghgd30pb24mpi1gmccp3xh4-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-doc \
  /nix/store/q2phs91xzrh2qblcgg665kdqra8r2a2x-ocaml5.5.2-rebez-unstable-2019-06-20-doc \
  /nix/store/9lrsprg1hmlf9yzyaprjddigy4nqbxc1-ocaml5.5.2-rebez-unstable-2019-06-20 \
  /nix/store/7qz0b4cpxf2dkfjsm6dbfq1mpjrjrwvk-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07 \
  /nix/store/2hjzl153m4bwdp3p21q0w7jw7qvqwd6r-ocaml4.14.5-ocamlformat-0.23.0-man \
  /nix/store/id2k7841k1qpvbzwva0mhp92nqr9wz3c-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-man \
  /nix/store/bwckl6b3bf88jgb1x3vdh8zd16w9l816-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-man \
  /nix/store/jcvxgl7pvvikzpxbp2lljxjl026vlw3r-ocaml4.14.5-ocamlformat-0.19.0 \
  /nix/store/ypnx2g7j9wk50xibnz1ab2gav1gha53v-ocaml4.14.5-ocamlformat-0.19.0-man \
  /nix/store/w77c3ap77jswn79873lwbsq5jvirrs4i-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-dev \
  /nix/store/a43shhms00xg1850qnzmqzas1dh4ikxk-ocaml4.14.5-ocamlformat-0.21.0 \
  /nix/store/wwc1xh7lfpsj929bdwxgv2r6gqxdfw64-ocaml4.14.5-ocamlformat-0.22.4 \
  /nix/store/mmknv7icwdfy4sdl3calsnhfy8wfm65s-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-man \
  /nix/store/n70vvl3fw1mmb53g5nd5ish426bi0v5k-ocaml4.14.5-ocamlformat-0.25.1-dev \
  /nix/store/k46bjfv659qx1dc1fnia9drks80avzd7-ocaml4.14.5-ocamlformat-0.21.0-doc \
  /nix/store/hnc1hfzvwm69flls685abgj5ricf6wlm-ocaml5.5.2-rtop-3.18.0 \
  /nix/store/32kxlrcmgxfwh5b9mjqrwkdxl6ixxfac-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07 \
  /nix/store/52d40x5b1h08nbc9wl592sjknb13pql9-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-doc \
  /nix/store/48lsg2rh0nl8szw8w67pkxj9wiqg1naz-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-dev \
  /nix/store/z54r8drp2njsgy0ik099ig2j62ayn8r9-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-man \
  /nix/store/ij3z3lzj0nggmgj2hv3wpffil9yncjh3-ocaml5.5.2-ocamlformat-0.29.0-dev \
  /nix/store/jdcs674vr1i5lg23kvmp91n962zlc4a6-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-dev \
  /nix/store/bgbjqnvwm12kj90bjica67dl4pjm5lzl-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-dev \
  /nix/store/2klhl269zwf3wa6rwdy4yyr55mvd729b-ocaml5.5.2-reason-3.18.0-man \
  /nix/store/81bzqdv816q4kkqrjsb4pcfi0qrjv394-ocaml5.5.2-console-0.1.0-unstable-2024-05-07 \
  /nix/store/yzjwi4ckg2m224x9lad2p1fkzalw5gzz-ocaml5.5.2-reason-react-0.17.0-man \
  /nix/store/fj1z6a8kz9sqabnq3b928298li8ff6p7-ocaml4.14.5-ocamlformat-0.23.0-doc \
  /nix/store/6b644922pknz0pik2iikxav4cxrqd53q-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-doc \
  /nix/store/jp5zd425xpxh31kzh8av25xqbww8wpcm-ocaml5.5.2-reperf-1.5.1-man \
  /nix/store/8zkwqm221r77hlr74dxh6m0l4054r1w4-ocaml4.14.5-ocamlformat-0.24.1-man \
  /nix/store/dsmpcvrms677fbyzcx0zbsgs20ssrs80-ocaml4.14.5-ocamlformat-0.20.0 \
  /nix/store/w9djcgx0dg7gc72klzg6hrkj5vxfai5g-ocaml4.14.5-ocamlformat-0.26.0 \
  /nix/store/1b77azjgxxicmcylq4bhvm3570mkqm1w-ocaml4.14.5-ocamlformat-0.20.0-man \
  /nix/store/qx86l4k9rvw898x9yq6j14m2am8bdbg5-ocaml4.14.5-ocamlformat-0.22.4-dev \
  /nix/store/ycyih25mmkyy26c3fzns9957ij2x8h16-ocaml5.5.2-reason-3.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y83acw41bknw5jgswgqlzzxgw8c32jy3-ocaml4.14.5-ocamlformat-0.21.0-dev \
  /nix/store/qmix9rh1wh61v3y5kiwa0ablb03hsql8-ocaml5.5.2-flex-unstable-2020-09-12-doc \
  /nix/store/d8ppzfalihlz1mr2kl1mxdwzx69jbh6r-ocaml5.5.2-ocamlformat-0.28.1-dev \
  /nix/store/zgzw73xik9f2c6rys0zg2s5awlk91h8y-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07 \
  /nix/store/p6m3y86qjybqfpnlhjrslxw2licv6vsv-ocaml4.14.5-ocamlformat-0.19.0-dev \
  /nix/store/xckdrp10hgcx97wl96kv26457qqxakjd-ocaml4.14.5-ocamlformat-0.20.1-man \
  /nix/store/1jpcw7rmdn999brslh9rlf6af5l1j6kc-ocaml5.5.2-reason-3.18.0 \
  /nix/store/wjp8zhp2g5fw2grlpvaq1fzn4427v2xa-ocaml4.14.5-ocamlformat-0.22.4 \
  /nix/store/li79i9a256661i6ny2r0pa5l67rpg4am-ocaml4.14.5-ocamlformat-0.25.1-man \
  /nix/store/p9vsz6wj9a3wzciwvqcgm6hdfvsrk0cx-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-man \
  /nix/store/v1i5f0kyh6d6i836pdim9hafz3habn8v-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-doc \
  /nix/store/c2gz7zwx2q0a22g1yiazb24mhc4ph41m-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-doc \
  /nix/store/9bn9bp9rv0akjs4g26abyjn8n4swi8g6-ocaml5.5.2-reason-3.18.0-doc \
  /nix/store/z1c5hn5rjlzdj5wikcjzd99qgyc43z1h-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-dev \
  /nix/store/hgisn601clkzlcbpyqn2grkpaf5v6d3j-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-dev \
  /nix/store/7mc88n2nyjql89fmfm7rhqq6xyx44lf0-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-dev \
  /nix/store/5zc9d6f1qv6dvly50gv05wlah4rway99-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-dev \
  /nix/store/yf9r1j0cfrla757z9m8ggqcw2qavawlb-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-man \
  /nix/store/f0mwzc8l6xdp6wz0gl4zqylc6ki0kpl6-ocaml4.14.5-ocamlformat-0.23.0-man \
  /nix/store/4g9qwbgb5wdxa3y1srm6n01c7bj8b96f-ocaml5.5.2-reason-react-0.17.0-man \
  /nix/store/q0wlv4ld4bd8dwdqqxk6q73yxrdx7cd4-ocaml5.5.2-fix-20261126-dev \
  /nix/store/gmj5qqci6n0y2wigmm8hjyl6gv5fhx6v-ocaml4.14.5-ocamlformat-0.23.0 \
  /nix/store/94z0as839pys0bb5y0fpkmbzqaji0fk8-ocaml4.14.5-ocamlformat-0.26.0-man \
  /nix/store/nkif2bmzvm4ib76bj0syynndzyp5h9x1-ocaml4.14.5-ocamlformat-0.19.0 \
  /nix/store/0gixym1gdzbc1i18l2h5fvx5hvingydk-ocaml4.14.5-ocamlformat-0.19.0-doc \
  /nix/store/fkz5jpxhq1djrslhkmfga7yv8q87yf17-ocaml5.5.2-ocamlformat-0.28.1-doc \
  /nix/store/4bjx1k73wc13v27y6vd9ikry1ak3ps1r-ocaml5.5.2-flex-unstable-2020-09-12-dev \
  /nix/store/1a87sl77q3qkikfc12l5gpvgk4185kc7-ocaml4.14.5-ocamlformat-0.21.0-doc \
  /nix/store/0klpv2s2ykphy1z6piyk76l9zlmr0dlz-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07 \
  /nix/store/6r06649r9w9zn7q1faj83kgd4d77br4s-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-dev \
  /nix/store/3mpx1b9m1fslrbyxfvmychsn7bj3qh76-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07 \
  /nix/store/vv1fi18h22aiy12zs455kfnllb2ysamb-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-doc \
  /nix/store/vc0wr9877mpm9fmagxp5c7ys8cnvx7q5-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-doc \
  /nix/store/jv262xfi7nzfdljz5kfgxxds7acb625a-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-doc \
  /nix/store/xcp1y465fml9dqcglrp16an4vrbvh140-ocaml5.5.2-ocamlformat-0.28.1 \
  /nix/store/0xfmn6f1bk89fgnhs9g82323f9zqvzfr-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-doc \
  /nix/store/qxq6m86b65p6a5zdlvaklqljjr6anic6-ocaml5.5.2-reason-3.18.0-dev \
  /nix/store/szz80dqirbw0wd6p5y37kj7lb1wbjsf0-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-dev \
  /nix/store/d4559wcmdym8lyxnhd6jn780zzsca988-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-man \
  /nix/store/a5qwvn4y4l093cq67hbw9d88gcqkrzas-ocaml5.5.2-fix-20261126-doc \
  /nix/store/95x7kfkrylrfy0gxj1n6cc8gpdzdim0j-ocaml5.5.2-reperf-1.5.1-doc \
  /nix/store/hp05000frzsiwm0j4vdgwpb9xndd91ks-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07 \
  /nix/store/wn6w87l0h14makbmz48ra36n976sdkhh-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-man \
  /nix/store/api7w55xnmj3b96xk93bpw3imz2qq85a-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-doc \
  /nix/store/b6v0md2lwssz81hkk6zhwml0fylv84pz-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07 \
  /nix/store/ak3aszy0wkvx7g77817gfigz4fh77j6d-ocaml4.14.5-ocamlformat-0.26.1-dev \
  /nix/store/a3zrvbwa12y6awid7cf7w05gyb01p8xw-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-doc \
  /nix/store/bxaa2ksv0h479q0j0cyznar8mbcax38v-ocaml4.14.5-ocamlformat-0.20.0-dev \
  /nix/store/1iwlzbhs57a87kgbcjhhff365hk9mnhl-ocaml4.14.5-ocamlformat-0.26.1 \
  /nix/store/qzz4q97c6k4lvyr6g8f9mlb6yc80jqv3-ocaml5.5.2-ocamlformat-0.29.0-doc \
  /nix/store/g1v8xwm4hqf57jkmsc09bcq685qb6k38-ocaml4.14.5-ocamlformat-0.24.1-man \
  /nix/store/m2240rnxg0bxbx4ikay1rr9wv391dzxn-ocaml4.14.5-ocamlformat-0.22.4-dev \
  /nix/store/awk57cszgqmfz4qagriigd0hr264fp3m-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07 \
  /nix/store/f8bf9413xk7rrlsrhp9jwlqyll5pppxs-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07 \
  /nix/store/d7vmpnkmq1jm794hjn346ykm37ca0k5w-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-dev \
  /nix/store/xgz635ypy4ggkg4j031d6w3axz93bgwf-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-man \
  /nix/store/27mmp57sq6zabff3zv57vff3ab2fknbl-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07 \
  /nix/store/kfldrjk86hrkhq6rj23brg6xs8ypswic-ocaml5.5.2-rebez-unstable-2019-06-20-man \
  /nix/store/h4q80dj0cvwdrljj0jc9178j0pxq90x6-ocaml5.5.2-reperf-1.5.1-dev \
  /nix/store/xxc5zrvdacp07nn4yh9hchm94addmfcy-ocaml4.14.5-ocamlformat-0.26.1-doc \
  /nix/store/mcqwfixsgf8i7f8f3458zmil575zcyn5-ocaml5.5.2-ocamlformat-lib-0.29.0-man \
  /nix/store/v599vzv8xmw1qgg7sjzmpvb4hmhhi7nw-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07 \
  /nix/store/xq107yld2w6j1cv3fcgs5l373wzgzg5p-ocaml4.14.5-ocamlformat-0.26.0 \
  /nix/store/py15szb18dscwrzyibial8bs70spvp0y-ocaml4.14.5-ocamlformat-0.20.0-doc \
  /nix/store/jmzgmif5h9r1zwp0h7c2jd9xl3538y0n-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-man \
  /nix/store/jmxaraqbnj0zv085l2sacl8najdn3zjc-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-dev \
  /nix/store/3y18v3wz7n89d86g947w75imywa6y61d-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-man \
  /nix/store/59skwi3a0hzffq2ih8wf2zyal22sl9x2-ocaml4.14.5-ocamlformat-0.22.4-doc \
  /nix/store/y245gm9j5ajhw4f68965wig2r9wl27rj-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-man \
  /nix/store/xd70s92a1ak3yvk9h1ls1rd3hgvd2x40-ocaml5.5.2-ocamlformat-0.29.0-dev \
  /nix/store/lnwnmyxx4q935z8p1bn1rmra9nvxx3jb-ocaml4.14.5-ocamlformat-0.26.0-doc \
  /nix/store/xm566qs47j47kjpxqn9p4s3chg1cic3z-ocaml5.5.2-rtop-3.18.0 \
  /nix/store/chcyly0hn7adrvi0xwh2kpa1am4hzacb-ocaml5.5.2-reason-react-0.17.0-doc \
  /nix/store/s0jwgq3x38hdq9n854rbr9d6iszvmp1x-ocaml4.14.5-ocamlformat-0.25.1 \
  /nix/store/l7img6phlms7kyp4a10klg7b9ccn6dmq-ocaml4.14.5-ocamlformat-0.21.0 \
  /nix/store/cd3426ijjwdrzrkws277gvfwsh0f9cz2-ocaml4.14.5-ocamlformat-0.23.0-doc \
  /nix/store/y2amhxxxk7jz7dghi18ndyjr60qdr6bc-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-doc \
  /nix/store/fb2z95fq690dyq8axzs1358dvpnxblxc-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07-man \
  /nix/store/n31rsma10745lvlr1w0h503r687m7jw6-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-dev \
  /nix/store/gwyi8xf116jf1j3liilw52anzia1hc4q-ocaml5.5.2-reason-3.18.0-man \
  /nix/store/qvb21r5b96rshb340fyqhsfrd9hxi3r2-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-doc \
  /nix/store/pghl1yzl448i4ccy5g7l0lr7wwngrwbl-ocaml4.14.5-ocamlformat-0.25.1-doc \
  /nix/store/avc7x8xnmkx16ifjya0sih5ik51nvssi-ocaml5.5.2-fs-0.0.2-unstable-2024-05-07-man \
  /nix/store/0qycv9nigq9g129asmn9kngrrnq8fi1w-ocaml5.5.2-flex-unstable-2020-09-12-man \
  /nix/store/im6iwr1s9m07rqxkmjirivflnw36n10q-ocaml5.5.2-ocamlformat-0.29.0 \
  /nix/store/7i312g16zbzwsqnfrh7sanidm1wzl5pg-ocaml4.14.5-ocamlformat-0.20.1-doc \
  /nix/store/4kcn6ziaq6mk0i2k7y9mxyl86nbylgjs-ocaml5.5.2-reason-react-0.17.0 \
  /nix/store/2v4clcbm81gh9g2piy115x0mj8c9d2wz-ocaml5.5.2-reason-react-0.17.0-dev \
  /nix/store/jm4qf3jjav81mgp0q8c514b6g7qv01di-ocaml5.5.2-fix-20261126-man \
  /nix/store/1xnrqbi9bfjpk9f8kvdf8iyvrgzf4rp6-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07 \
  /nix/store/rq0liz8hibrdy1abf0mym35lxhsr42hl-ocaml4.14.5-ocamlformat-0.26.0-dev \
  /nix/store/a0awl8kk1kbslfpm508r5s4zsmbzgq77-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07 \
  /nix/store/qxm1pd83s2ri2pp3jb9rzq13m1bp0mm6-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07 \
  /nix/store/sfdfnin9h97lnwca76q128j1nsq80iww-ocaml5.5.2-fp-0.0.1-unstable-2024-05-07-man \
  /nix/store/fzhpj64sd42j5dz5ccc6wz7zmljyhy8f-ocaml5.5.2-unicode-0.0.0-unstable-2024-05-07-doc \
  /nix/store/553z0y58nnvzymbzds5n8zn62a1gjm73-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07-man \
  /nix/store/rzrvky4whr00kwjc44838vb7qsy23lk7-ocaml5.5.2-utf8-0.1.0-unstable-2024-05-07-dev \
  /nix/store/aq1z4zc2n8bkikiap2n0rhrd9lml634p-ocaml4.14.5-ocamlformat-0.23.0-dev \
  /nix/store/6hjy609ngjix1b0q2pdcqwg3g8yfyxbl-ocaml5.5.2-qcheck-rely-1.0.2-unstable-2024-05-07 \
  /nix/store/2kddlji0pdkviv1kas75x2a4v94mpqpa-ocaml5.5.2-console-0.1.0-unstable-2024-05-07-man \
  /nix/store/n0ak9blzrdgvapww06wyllc9aklpbbvp-ocaml5.5.2-rely-junit-reporter-1.0.0-unstable-2024-05-07-man \
  /nix/store/nck16vpifywx4mnl8xpjs8nrcfvz7jnr-ocaml5.5.2-flex-unstable-2020-09-12 \
  /nix/store/xfm27czhrlss8y9539hfk6l0kw1hsgmz-ocaml5.5.2-rebez-unstable-2019-06-20 \
  /nix/store/f7277kwmcsgmqs6pl6a6vhk3mdwx50gh-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07 \
  /nix/store/c1abc4s42y9wicw79izvryq8jx5infhs-ocaml5.5.2-dir-0.0.1-unstable-2024-05-07-dev \
  /nix/store/j8qd1b2vkyiy6crwhxqnngc9jpq6m79n-ocaml4.14.5-ocamlformat-0.25.1-dev \
  /nix/store/zlbphd96pyjz7flybd49ncj1v9p32kal-ocaml4.14.5-ocamlformat-0.21.0-man \
  /nix/store/h1dbz6nzaqz702sx8gzjhgk6hfvpq1r4-ocaml4.14.5-ocamlformat-0.20.1-dev \
  /nix/store/mxa5s5p73hpcr78g8f68rvbkbz8a5vs4-ocaml4.14.5-ocamlformat-0.19.0-man \
  /nix/store/im4djmldphs27yifckhm8kwdgphzjazj-ocaml5.5.2-ocamlformat-0.28.1-man \
  /nix/store/d9wkhrs2rcfncxx91wm86iladff9blyj-ocaml4.14.5-ocamlformat-0.24.1-doc \
  /nix/store/maava8kwb69wy06dq17y3y2i5jkwhwjv-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-dev \
  /nix/store/3855014j42hnmw0p05rrh5dbarzvpv32-ocaml5.5.2-ocamlformat-0.29.0-man \
  /nix/store/iy4lywki8sdi2jiv67ix9afkrf183dg7-ocaml5.5.2-fix-20261126 \
  /nix/store/334z43vx7jm9x2mx775w8xzp2dx1y8hr-ocaml4.14.5-ocamlformat-0.20.0 \
  /nix/store/jkcd9zy6zmf211w9k81i35lvqkcg8141-ocaml4.14.5-ocamlformat-0.24.1 \
  /nix/store/48mwhnzqy1apgwvplsq22qj3wy2wdzwj-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-dev \
  /nix/store/ja9dsq72530z0i83lywj9i8064iiy9bd-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-dev \
  /nix/store/dxalj8y3jricf1nkrjcfnw7zi49ssmdh-ocaml5.5.2-refmterr-3.3.0-unstable-2024-05-07-man \
  /nix/store/hqhan02rj6vs4bhzyg1y9ydmpw08qdci-ocaml5.5.2-ocamlformat-lib-0.29.0-dev \
  /nix/store/9qnvd9ifjmin2fdq06hbmw34511fvkkv-ocaml5.5.2-pastel-0.3.0-unstable-2024-05-07-man \
  /nix/store/amn5y9f0gf0l9yaykg4a051z0q5vvlf0-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-doc \
  /nix/store/6lpd65sj4sis3xs0wjv4ig7ddsyknz16-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-dev \
  /nix/store/y1ll3wmnpg3m82wfmr4zv8dzrry8mk3l-ocaml5.5.2-rebez-unstable-2019-06-20-dev \
  /nix/store/ci5bnv9awfncpn3cmcmc0ciy1xw1l512-ocaml5.5.2-reperf-1.5.1-man \
  /nix/store/rlsc7a51f7cv9xz57qry9nxbf9p2sndm-ocaml5.5.2-ocamlformat-lib-0.29.0 \
  /nix/store/g6315sjh129v4mx65cncn9a2s8r0022d-ocaml5.5.2-frame-0.0.1-unstable-2024-05-07-doc \
  /nix/store/1ab0g65fn06fn4hb54m7h358p05y43jk-ocaml4.14.5-ocamlformat-0.24.1-dev \
  /nix/store/jjflbzg47swchabaxqdiqbcnhbdsq7yx-ocaml4.14.5-ocamlformat-0.22.4-man \
  /nix/store/p735qjx7cb3568vgjxs6njv8k4pb80yi-ocaml5.5.2-rely-4.0.0-unstable-2024-05-07-doc \
  /nix/store/d2l2i2kcl1gg3snhdpa6j5mbbwyd56dc-ocaml5.5.2-unicode-config-0.0.0-unstable-2024-05-07-doc \
  /nix/store/2hy7lca84f63r8l6qr6qmm1qwlj3yacc-ocaml4.14.5-ocamlformat-0.20.0-man \
  /nix/store/bv6vfpjw5vzljj71m5g9w00wksizv33h-ocaml4.14.5-ocamlformat-0.20.1 \
  /nix/store/afixnkp21brczia0gxhflx7l2d6pshjb-ocaml5.5.2-pastel-console-0.0.0-unstable-2024-05-07 \
  /nix/store/d5rch724p1yjmb4mafnvcymzday5gq9y-ocaml4.14.5-ocamlformat-0.26.1-man \
  /nix/store/8a4kyxjfizll3nfvlyinnp8l5aqz31az-ocaml5.5.2-ocamlformat-lib-0.29.0-doc \
  /nix/store/rrsiv16xqr46dnk095qffrwlgap2b6fz-ocaml5.5.2-rebez-unstable-2019-06-20-doc \
  /nix/store/j6iy9340agk2h3fzskikdf5f20ykkzan-ocaml5.5.2-reperf-1.5.1 \
  /nix/store/j19g7n2968xc8d23xsx8ngfwmmzc3idd-ocaml5.5.2-console-0.1.0-unstable-2024-05-07 \
  /nix/store/qm1d45gf3pw0ar0f4789ffh3vlk2av13-ocaml5.5.2-cli-0.0.1-alpha-unstable-2024-05-07-doc \
  /nix/store/8ngb20cbni61xn9kxfjrc7s5zw1sik6y-ocaml5.5.2-file-context-printer-0.0.3-unstable-2024-05-07-dev
```
---
### `x86_64-linux`

  :white_check_mark: 39 packages built:

- ocamlPackages.fix (ocamlPackages_latest.fix)
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_29_0)
- ocamlPackages.ocamlformat-lib (ocamlPackages_latest.ocamlformat-lib)
- ocamlformat_0_28_1 (ocamlPackages.ocamlformat_0_28_1)
- reason (ocamlPackages.reason)
- ocamlPackages.reason-native.cli (ocamlPackages_latest.reason-native.cli)
- ocamlPackages.reason-native.console (ocamlPackages_latest.reason-native.console)
- ocamlPackages.reason-native.dir (ocamlPackages_latest.reason-native.dir)
- ocamlPackages.reason-native.file-context-printer (ocamlPackages_latest.reason-native.file-context-printer)
- ocamlPackages.reason-native.fp (ocamlPackages_latest.reason-native.fp)
- ocamlPackages.flex (ocamlPackages_latest.flex)
- ocamlPackages.reason-native.frame (ocamlPackages_latest.reason-native.frame)
- ocamlPackages.reason-native.pastel (ocamlPackages_latest.reason-native.pastel)
- ocamlPackages.reason-native.pastel-console (ocamlPackages_latest.reason-native.pastel-console)
- ocamlPackages.reason-native.qcheck-rely (ocamlPackages_latest.reason-native.qcheck-rely)
- ocamlPackages.reason-native.fs (ocamlPackages_latest.reason-native.fs)
- ocamlPackages.reason-native.rely (ocamlPackages_latest.reason-native.rely)
- ocamlPackages.reason-native.refmterr (ocamlPackages_latest.reason-native.refmterr)
- ocamlPackages.reason-native.rely-junit-reporter (ocamlPackages_latest.reason-native.rely-junit-reporter)
- ocamlPackages.reason-native.unicode-config (ocamlPackages_latest.reason-native.unicode-config)
- ocamlPackages.reason-native.utf8 (ocamlPackages_latest.reason-native.utf8)
- ocamlPackages.reason-react (ocamlPackages_latest.reason-react)
- ocamlPackages.rebez (ocamlPackages_latest.rebez)
- ocamlPackages.reperf (ocamlPackages_latest.reperf)
- rtop (ocamlPackages.rtop)
- ocamlPackages.reason-native.unicode (ocamlPackages_latest.reason-native.unicode)
- ocamlformat_0_19_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_20_0
- ocamlformat_0_27_0
- ocamlformat_0_26_2
- fstar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fstar

  :white_check_mark: 38 packages built:

- ocamlPackages.fix (ocamlPackages_latest.fix)
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_29_0)
- ocamlPackages.ocamlformat-lib (ocamlPackages_latest.ocamlformat-lib)
- ocamlformat_0_28_1 (ocamlPackages.ocamlformat_0_28_1)
- reason (ocamlPackages.reason)
- ocamlPackages.flex (ocamlPackages_latest.flex)
- ocamlPackages.reason-native.console (ocamlPackages_latest.reason-native.console)
- ocamlPackages.reason-native.dir (ocamlPackages_latest.reason-native.dir)
- ocamlPackages.reason-native.cli (ocamlPackages_latest.reason-native.cli)
- ocamlPackages.reason-native.fp (ocamlPackages_latest.reason-native.fp)
- ocamlPackages.reason-native.frame (ocamlPackages_latest.reason-native.frame)
- ocamlPackages.reason-native.fs (ocamlPackages_latest.reason-native.fs)
- ocamlPackages.reason-native.pastel (ocamlPackages_latest.reason-native.pastel)
- ocamlPackages.reason-native.pastel-console (ocamlPackages_latest.reason-native.pastel-console)
- ocamlPackages.reason-native.file-context-printer (ocamlPackages_latest.reason-native.file-context-printer)
- ocamlPackages.reason-native.qcheck-rely (ocamlPackages_latest.reason-native.qcheck-rely)
- ocamlPackages.reason-native.rely (ocamlPackages_latest.reason-native.rely)
- ocamlPackages.reason-native.refmterr (ocamlPackages_latest.reason-native.refmterr)
- ocamlPackages.reason-native.unicode (ocamlPackages_latest.reason-native.unicode)
- ocamlPackages.reason-native.unicode-config (ocamlPackages_latest.reason-native.unicode-config)
- ocamlPackages.reason-native.utf8 (ocamlPackages_latest.reason-native.utf8)
- ocamlPackages.reason-react (ocamlPackages_latest.reason-react)
- ocamlPackages.rebez (ocamlPackages_latest.rebez)
- ocamlPackages.reperf (ocamlPackages_latest.reperf)
- ocamlPackages.reason-native.rely-junit-reporter (ocamlPackages_latest.reason-native.rely-junit-reporter)
- rtop (ocamlPackages.rtop)
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_19_0
- ocamlformat_0_26_2
- ocamlformat_0_27_0

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- fstar
- ocamlformat_0_26_2
- ocamlformat_0_27_0

  :white_check_mark: 36 packages built:

- ocamlPackages.fix (ocamlPackages_latest.fix)
- ocamlPackages.flex (ocamlPackages_latest.flex)
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_29_0)
- ocamlPackages.ocamlformat-lib (ocamlPackages_latest.ocamlformat-lib)
- ocamlformat_0_28_1 (ocamlPackages.ocamlformat_0_28_1)
- reason (ocamlPackages.reason)
- ocamlPackages.reason-native.cli (ocamlPackages_latest.reason-native.cli)
- ocamlPackages.reason-native.console (ocamlPackages_latest.reason-native.console)
- ocamlPackages.reason-native.dir (ocamlPackages_latest.reason-native.dir)
- ocamlPackages.reason-native.file-context-printer (ocamlPackages_latest.reason-native.file-context-printer)
- ocamlPackages.reason-native.fp (ocamlPackages_latest.reason-native.fp)
- ocamlPackages.reason-native.frame (ocamlPackages_latest.reason-native.frame)
- ocamlPackages.reason-native.fs (ocamlPackages_latest.reason-native.fs)
- ocamlPackages.reason-native.pastel (ocamlPackages_latest.reason-native.pastel)
- ocamlPackages.reason-native.pastel-console (ocamlPackages_latest.reason-native.pastel-console)
- ocamlPackages.reason-native.qcheck-rely (ocamlPackages_latest.reason-native.qcheck-rely)
- ocamlPackages.reason-native.refmterr (ocamlPackages_latest.reason-native.refmterr)
- ocamlPackages.reason-native.rely (ocamlPackages_latest.reason-native.rely)
- ocamlPackages.reason-native.rely-junit-reporter (ocamlPackages_latest.reason-native.rely-junit-reporter)
- ocamlPackages.reason-native.unicode (ocamlPackages_latest.reason-native.unicode)
- ocamlPackages.reason-native.unicode-config (ocamlPackages_latest.reason-native.unicode-config)
- ocamlPackages.reason-native.utf8 (ocamlPackages_latest.reason-native.utf8)
- ocamlPackages.reason-react (ocamlPackages_latest.reason-react)
- ocamlPackages.rebez (ocamlPackages_latest.rebez)
- ocamlPackages.reperf (ocamlPackages_latest.reperf)
- rtop (ocamlPackages.rtop)
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
