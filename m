From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-f: 0.5.1 -> 0.5.2
Date: Fri, 30 Oct 2026 17:22:54 +0000
Message-ID: <535968.c6528964335@nixpkgs.nixlore.dev>
In-Reply-To: <535968@nixpkgs.nixlore.dev>
References: <535968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535968#issuecomment-6528964335
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535968 --eval local`
Commit: [`f2c4bc604743fc7083a84eba6f6392f76a28f728`](https://github.com/NixOS/nixpkgs/commit/f2c4bc604743fc7083a84eba6f6392f76a28f728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2c4bc604743fc7083a84eba6f6392f76a28f728..pull/535968/head))
Merge: [`35cb044bf042a82f453ab65ed1fdc137045ebcb0`](https://github.com/NixOS/nixpkgs/commit/35cb044bf042a82f453ab65ed1fdc137045ebcb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41082745162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1aiws558nsjdzavnaxkfn3g485lk7znc-python3.14-dftd4-4.2.0-dist \
  /nix/store/p91qb8w8d0qd0hiwlpywnlphc4hmr3cc-toml-f-0.5.2 \
  /nix/store/pzz2lv9q4861wyfwlg3c3syhjbrwvblx-SIRIUS-7.12.0 \
  /nix/store/xa6p06ycrd0nglqk0pzcncc71qxz08ig-SIRIUS-7.12.0-dev \
  /nix/store/ahaanmhsg1jz6p7wbj7q6z9bk9dqxhwv-python3.13-dftd4-4.2.0 \
  /nix/store/is52rjpxqvvm8s95abx8a756qfm2v67q-multicharge-0.5.0 \
  /nix/store/f768rfiffq8bcicpcm9i9nxf8hr92rz1-SIRIUS-7.12.0 \
  /nix/store/v2nyrpbc1gm6vvn1s869jmiqf6idifgc-python3.13-dftd3-1.6.0-dist \
  /nix/store/m6shlx229csp6m7fmykygd9hjn8fvidk-python3.13-dftd3-1.6.0 \
  /nix/store/fcicx1kpr168mmiyhg39sq5yhsl63nws-dftd4-4.2.0-dev \
  /nix/store/5ajsaz9qzh9gjgyschj0y831xlh8359b-mstore-0.4.0-dev \
  /nix/store/712amgfj1agy3miiqajfvisdnrq4x56v-simple-dftd3-1.6.0-dev \
  /nix/store/czw707vi4jwizbny0zaqs09id0wmjy15-python3.14-dftd3-1.6.0-dist \
  /nix/store/ihd3n7f3l7m0nqdzc8al7vqjc8r0i6b0-jonquil-0.3.2 \
  /nix/store/pwq83pf4hpqdjaarcdxj308wasv7vf4n-SIRIUS-7.12.0 \
  /nix/store/l27an7r5bl5v07r9k2gy24k9whlrmbbb-python3.13-dftd4-4.2.0-dist \
  /nix/store/f2j07nwm1kiqqml3jgc55vsspmwf9myi-jonquil-0.3.2-dev \
  /nix/store/c62bm9pqw1fr69vxzq9cf87gv9ilyh66-SIRIUS-7.12.0-dev \
  /nix/store/fiz69ahrh5lwd3422q8c6mn2czyz9nc4-numsa-0.2.0 \
  /nix/store/bg813zw50z24qmms82wkyr25xn8asr22-cp2k-2026.2 \
  /nix/store/5k8plvd05iyq7m9axgvmkp43hfvqif69-mctc-lib-0.5.1-dev \
  /nix/store/p9931yllkcag3q7aj71x8j5rdkx2576k-python3.14-dftd4-4.2.0 \
  /nix/store/pl60fyq0yjl8jfav8lf2imb2zig7kbv0-python3.14-dftd3-1.6.0 \
  /nix/store/sx2rysxg59y0shnv93ig55ghy5rk9irb-toml-f-0.5.2-dev \
  /nix/store/s72rxaadrg4vpsa48jvp5qv921wf59hp-simple-dftd3-1.6.0 \
  /nix/store/xjf92a9nk8m2bhj4bgnl0hphifp7s36h-multicharge-0.5.0-dev \
  /nix/store/i29kmc6vmi1xiinarm5897pg9grfvmjp-cpcm-x-1.1.0-dev \
  /nix/store/8a4xlzii9f5qya31qzyrww947gfqd6a8-mctc-lib-0.5.1 \
  /nix/store/69n4i83yjrgp8q9adsz4ra2fjphcmx87-cpcm-x-1.1.0 \
  /nix/store/ry70z1dbr7455ybwz0qb27kz2v2saadn-mstore-0.4.0 \
  /nix/store/bpiz5wd7lk44lpf5vdz4n9yz36xqadcr-numsa-0.2.0-dev \
  /nix/store/6cpr52x19ahbpqnc2k7nz3pw2bh17p9h-dftd4-4.2.0 \
  /nix/store/r53vm3m2qf0bxxfazfjcr7n4pfbh2knv-cp2k-2026.2-dev \
  /nix/store/1aw01k5wm2aq5qg76hmrwar7vian6i44-SIRIUS-7.12.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ja2ks7js0g1l6ppfmi1h72frlwkqgskl-jonquil-0.3.2 \
  /nix/store/6ka0hb17qkrw9jj0ry13vs2dv25bgfs6-python3.14-dftd3-1.6.0-dist \
  /nix/store/d4xrh84fq0sn2didw7ppslc35pcg6ki1-python3.13-dftd4-4.2.0 \
  /nix/store/j1bl56wavmgksrdd4bsan07p4635ycjx-python3.13-dftd4-4.2.0-dist \
  /nix/store/snmhjr42k79ckmdawygpwsnzby7bq74s-dftd4-4.2.0 \
  /nix/store/mq5i20h2azvvc3j55djm84ay8fhirvjq-mctc-lib-0.5.1 \
  /nix/store/jkvipdxljdj7477a395y9kbwr92wj9k0-simple-dftd3-1.6.0 \
  /nix/store/cjpqp0888v341z7xc1hkxjxc8wadgxvd-python3.14-dftd4-4.2.0-dist \
  /nix/store/kdbhyzwbx8xxs890i0b5p0xjzymkivmw-simple-dftd3-1.6.0-dev \
  /nix/store/5wvqzjsgcc0qvnbrn1x58ch2f5qn53mh-mctc-lib-0.5.1-dev \
  /nix/store/b2psfbc7wnbyaj6hblhmcvbvskvr554a-mstore-0.4.0-dev \
  /nix/store/c2xmp3nr3p8bminbaixp4i57x2fxbcg4-python3.13-dftd3-1.6.0-dist \
  /nix/store/kanmf4b9xyy8kfl2alha0lp573xs9wxg-numsa-0.2.0 \
  /nix/store/sch59ggsb9bl8lqmclr7lirz87q8pvv8-multicharge-0.5.0 \
  /nix/store/vxra42y3v9i4fjvv1zp0q5skmivqj649-toml-f-0.5.2 \
  /nix/store/gk2sg5rqw6prxphk4lv3a89r655lrf3k-SIRIUS-7.12.0 \
  /nix/store/w4br36j49nkvhbp80x9bp7ip715zsmx6-cpcm-x-1.1.0-dev \
  /nix/store/ly6qmf0b290vli5zgawrc1nw5svb0fx3-mstore-0.4.0 \
  /nix/store/cwiqygwyz5v5ikq8v2nbdrshcj2kjfhp-python3.14-dftd3-1.6.0 \
  /nix/store/pwwap0fzg772j43kmjrj7w4qh1hmqgx0-toml-f-0.5.2-dev \
  /nix/store/cnnyhj1c6wj6079695zskmx4xjihkqwz-cpcm-x-1.1.0 \
  /nix/store/rcjl91jfsjcxci9n2dimfwdhfn4bcr48-SIRIUS-7.12.0-dev \
  /nix/store/mxnbbnrvc50nrzsizbil92l3x5dwvz0r-numsa-0.2.0-dev \
  /nix/store/hgkrpdlnkambkyrf8z25avs389b7451g-python3.14-dftd4-4.2.0 \
  /nix/store/wz652f76kx5nla4hx7i6mw1s0h0iwl8q-SIRIUS-7.12.0 \
  /nix/store/gcjigzn2yp493p8bg1bf8s1z265dzp6w-SIRIUS-7.12.0-dev \
  /nix/store/97y68qvw3ps9bsnk0lkzvkwn0f6c8ggp-dftd4-4.2.0-dev \
  /nix/store/llp9kl09r8nxcrc9cb1ry02i7hfn7qdb-SIRIUS-7.12.0 \
  /nix/store/h0wdqvckdpk2gsms62ljdq05xxn318hq-multicharge-0.5.0-dev \
  /nix/store/pii621bpzswx8mjk3mmvxnywymyqlbmx-SIRIUS-7.12.0-dev \
  /nix/store/x0ibwcv80bi8qiz3livgnmy5gha9pkrd-jonquil-0.3.2-dev \
  /nix/store/zjpk69x4j8wrdc5f2igw34hi6chh7q5n-python3.13-dftd3-1.6.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.tblite
- python314Packages.tblite
- tblite
- xtb

  :white_check_mark: 17 packages built:

- dftd4
- jonquil
- mctc-lib
- mstore
- multicharge
- numsa
- cpcm-x
- python313Packages.dftd4
- python313Packages.sirius
- python314Packages.dftd4
- cp2k
- python314Packages.sirius
- simple-dftd3
- sirius
- toml-f
- python314Packages.simple-dftd3
- python313Packages.simple-dftd3

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.tblite
- python314Packages.tblite
- tblite
- xtb

  :white_check_mark: 16 packages built:

- jonquil
- mctc-lib
- mstore
- multicharge
- dftd4
- numsa
- cpcm-x
- python313Packages.dftd4
- python314Packages.dftd4
- python313Packages.sirius
- python314Packages.sirius
- simple-dftd3
- sirius
- toml-f
- python314Packages.simple-dftd3
- python313Packages.simple-dftd3
