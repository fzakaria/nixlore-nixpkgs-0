From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.persistent: 6.8 -> 6.9
Date: Sat, 31 Oct 2026 05:42:42 +0000
Message-ID: <518595.c6539687493@nixpkgs.nixlore.dev>
In-Reply-To: <518595@nixpkgs.nixlore.dev>
References: <518595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518595#issuecomment-6539687493
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 518595`
Commit: [`f772b5b4026c93bc922855341b260ea78af32702`](https://github.com/NixOS/nixpkgs/commit/f772b5b4026c93bc922855341b260ea78af32702) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f772b5b4026c93bc922855341b260ea78af32702..pull/518595/head))
Merge: [`84639b2d1ab2dc2cb691978b01e682a7e57fec13`](https://github.com/NixOS/nixpkgs/commit/84639b2d1ab2dc2cb691978b01e682a7e57fec13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41168411145/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgmignqp43ziw5icgfdi4j9krs5iihkl-python3.13-zope-index-8.0-dist \
  /nix/store/l2hzbwg7a1d7h45a5bz0d0xdk7828w8p-python3.14-zope-index-8.0-dist \
  /nix/store/rh9q33jl52w2g4p9kj49bk54bfih957v-python3.13-zope-security-8.3-dist \
  /nix/store/bx1vmxdbamawvdkwk3m78m1njigi9dd2-python3.13-zope-size-6.0 \
  /nix/store/vi1j65ycaz56jrb2zlji4709131rby2p-vulnix-1.12.5 \
  /nix/store/v8r8hs8nrsfq562sqamyk78qninwapyi-python3.14-zope-size-6.0 \
  /nix/store/cyimdr9q1x9ibwk841znzw7kfw3q5nk8-python3.14-zodb-6.3-dist \
  /nix/store/7nvmd85q7j0g1spw0n3qsldgkvm77a1w-python3.14-zope-security-8.3-dist \
  /nix/store/nn2fapp38hjj3x9ancgy80viyck5lk9g-vulnix-1.12.5-man \
  /nix/store/4ckac49rfi0czx7p9rcdjs6y7cip70xb-python3.14-btrees-6.5-dist \
  /nix/store/hc9nz9yxqbzs8bw4mm0fqwppxk6iqg69-python3.14-zodb-6.3 \
  /nix/store/9cmicq126vishmbnw0bjv4wp1m75ajbd-python3.14-zope-size-6.0-dist \
  /nix/store/9fqzgakm4x159kfw2lmi03x23sds605m-python3.14-zope-security-8.3 \
  /nix/store/gwkyangbffji7l7hlbhkxr74062wkkbs-python3.14-zope-index-8.0 \
  /nix/store/facb0zps98rzlnnzx5p8q7gnw1dj12hs-python3.14-persistent-6.9 \
  /nix/store/039szxgmk0c63zzyfcm1cyisw9zzmmkb-python3.13-zope-index-8.0 \
  /nix/store/5z9drpv59kvdyz7bl6lfknrbazl559a9-python3.13-zodb-6.3 \
  /nix/store/750s1n22wvq7bbh9hj8z5yxxyv0x38ii-python3.13-zodb-6.3-dist \
  /nix/store/4xdrms697wizinysl5047cfh9hbjwr1b-vulnix-1.12.5-doc \
  /nix/store/vgil6ybn2p40yy66w8z9p8gkhgxxs1gh-vulnix-1.12.5-dist \
  /nix/store/p0zsg1l4mfhrbsqxp4a6ajp40mhiyrbj-python3.14-btrees-6.5 \
  /nix/store/fbl34d8r283fscl8mj7qwn3fm3mvfhbc-python3.13-btrees-6.5-dist \
  /nix/store/ivgh71x3ijmb261rqk54xv43f1nk36hq-python3.13-persistent-6.9 \
  /nix/store/qlaf0lrjxm6i7k2c1f1mdljm4mfpmmp4-python3.13-zope-size-6.0-dist \
  /nix/store/if3cmvdp68336fzcw8g36dyvijsji3rx-python3.14-persistent-6.9-dist \
  /nix/store/cmaizgr064ap8q4xl7j5s3q2f3aca891-python3.13-btrees-6.5 \
  /nix/store/n47rr32xjgxfiv2x2k5sifn4ah48n11j-python3.13-persistent-6.9-dist \
  /nix/store/qmhbpm3pf9p89520ma964lipicr40nan-python3.13-zope-security-8.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmvvz9vzfkg26i8xqn3lm4w7r4l4xbhf-python3.14-persistent-6.9-dist \
  /nix/store/mn5cd0jqfvybwfrvfqrvnncngv2w1kix-vulnix-1.12.5 \
  /nix/store/awiarxvlqzxfd1rfzwybxk9dnc2snyi2-python3.13-zope-size-6.0-dist \
  /nix/store/jimsazsk28pb224dk17pqd8ynfqrkf10-python3.14-btrees-6.5 \
  /nix/store/49l6x0xi8hi4ck5wk2q8ry5wdxd74j19-python3.13-zodb-6.3-dist \
  /nix/store/5pcif9wsdcipk24mxi8dp488217hj6jf-python3.13-zope-size-6.0 \
  /nix/store/4jwyvrfjmdy8kj01x4va03ji8q79hrh6-python3.14-zope-size-6.0-dist \
  /nix/store/x7zdm1rpkhnawcijjiphzp1xnhcdx6fx-python3.13-zope-security-8.3-dist \
  /nix/store/059j99rq23nnv6vnsn074n9390jbx1bq-python3.14-zodb-6.3-dist \
  /nix/store/6kqb9l4ckgf637lbd9kcpbyj9f62ncdv-vulnix-1.12.5-dist \
  /nix/store/p7w7l4xbk0sczgp3n2af5wwgh9nk4kb2-python3.13-btrees-6.5 \
  /nix/store/2fpzx08nbhz2j3lxxvvspjv3kdcjxj0j-python3.14-zope-security-8.3 \
  /nix/store/06j03cvwzz1k4v75f7f4f8kbva2z7l54-python3.13-zope-index-8.0 \
  /nix/store/3spk8ar36wn6js9f2cz4nj8i48fagbn2-python3.14-zodb-6.3 \
  /nix/store/mzqspfqf4yzc52hpb6843jpqlw51gkla-python3.14-zope-size-6.0 \
  /nix/store/i94dvbkvjyf3d6mfcb58cq5hn463arh3-python3.13-persistent-6.9-dist \
  /nix/store/nirjj8q4xynvpyddqgj52pdis9w0l955-python3.13-btrees-6.5-dist \
  /nix/store/syc405c70wi48flc7pglcli04cd1qmi6-python3.14-zope-security-8.3-dist \
  /nix/store/1ij6rlixidxfizwwm2ldqdylsw2gbs9m-python3.14-zope-index-8.0-dist \
  /nix/store/7ff0ir3rn4z80ndj8328kv7j6q0460gz-python3.13-zodb-6.3 \
  /nix/store/3snz9fh7qyran1r9szmdvgshlzab5al1-python3.13-zope-index-8.0-dist \
  /nix/store/636zl6sj5zdag5r63glgqsr339ax8v64-python3.13-persistent-6.9 \
  /nix/store/i7vin4v0hkxkynpiml4g2lrwjpcgx9r6-python3.13-zope-security-8.3 \
  /nix/store/6g4ym5xhncl06bvmhdx2740xhai06p3q-python3.14-btrees-6.5-dist \
  /nix/store/7srcig78byp3z6zk18grbgarw1n5rv39-python3.14-zope-index-8.0 \
  /nix/store/cjz2jkkmm56nxzzbrbl90k6kgw209k8m-vulnix-1.12.5-man \
  /nix/store/qnvim3yncbpz6vixh61kv6rsdfbvmz2s-python3.14-persistent-6.9 \
  /nix/store/a90z9m3x8fdy89bajv4ncmdsjj417xma-vulnix-1.12.5-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4y6wfb1hf7phlsjiskixsshd8mnr7gv7-python3.13-zope-index-8.0 \
  /nix/store/qxpn7dzfgiz9bi2qfx0aj52xnz9x2gd6-python3.14-btrees-6.5-dist \
  /nix/store/1k7ss0cd5ivj13qvnqp7ylnayj9p72m7-vulnix-1.12.5 \
  /nix/store/lwvnfl227spxxhlhifvib0l3qs7mmlzb-python3.13-zope-size-6.0 \
  /nix/store/ijzzc2i2p9ixq9p3xklpwc1gfar6z66b-python3.13-zodb-6.3-dist \
  /nix/store/g766kzl8qvxwv80p623iqaq8r91f27li-python3.13-zope-security-8.3 \
  /nix/store/ddx0sdsz7ad3jmdkidxx792iq8jkayli-python3.14-zope-index-8.0-dist \
  /nix/store/q9wnkj9maxjbqvjh89zrryy9qwinf7pb-python3.14-zodb-6.3 \
  /nix/store/89ps9b9j91a89czw9iifsk2dz82j6jxm-python3.14-zodb-6.3-dist \
  /nix/store/4rpi6lsdsl6zg5b9gnhr0srdvbdy7bzc-python3.14-zope-security-8.3 \
  /nix/store/cgpshg7938yw64klbpbjqb8rrd7g5ycd-python3.14-zope-size-6.0 \
  /nix/store/mdcn8xclbvjfcr8knq4qv7ipd24bf0ld-python3.14-btrees-6.5 \
  /nix/store/9cqs9a94nmwl3qj0gwqd9q66q7i2iaj6-python3.14-persistent-6.9-dist \
  /nix/store/x1b4di739p1izkknjqn8fkg59grd8m6q-python3.14-zope-security-8.3-dist \
  /nix/store/l5kkwgg2pvg41n6acza8mrldqzb0v5vi-vulnix-1.12.5-doc \
  /nix/store/3wjr0120svi3kqv2bl2x2f3qa0nhgj8m-python3.13-btrees-6.5-dist \
  /nix/store/3w8rscazdmnmq1rjwwfgxm1fvqg93jkl-python3.13-persistent-6.9 \
  /nix/store/7pg1y4r84qizdlqmq12qdk6y8gqb1hsb-python3.13-btrees-6.5 \
  /nix/store/4yxj4dljb6makpzs7mv1csgxbsxr9zmw-python3.13-zope-security-8.3-dist \
  /nix/store/w3lql2hhjnv8w9pak61qklp141ivk628-vulnix-1.12.5-dist \
  /nix/store/iw9lvvjpxh5ckwcvp7hgqblsc4gaqi8p-python3.13-zope-size-6.0-dist \
  /nix/store/vz0sih01n694fdr5ygqa37zlfp3p59sn-python3.13-zope-index-8.0-dist \
  /nix/store/i0y2571cfga3zrp5v5qbhl9gbfm6xs8h-python3.13-persistent-6.9-dist \
  /nix/store/zq65a00q6v49s69vihiwxqsi3knlcdjd-python3.14-zope-size-6.0-dist \
  /nix/store/097wwdsdmb4db91dnw05450smm2sh06b-python3.14-zope-index-8.0 \
  /nix/store/7xm9cc4ki50bk7nic1362jf9cynbpmrf-python3.14-persistent-6.9 \
  /nix/store/wcw3byh7iy383dx7rxjymawq50cvipxv-python3.13-zodb-6.3 \
  /nix/store/gy4qspilicxhv5lg29k2snh706anvgm5-vulnix-1.12.5-man
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.dedupe
- sbomnix
- python314Packages.dedupe

  :white_check_mark: 13 packages built:

- python313Packages.btrees
- python313Packages.zodb
- python313Packages.persistent
- python313Packages.zope-security
- python313Packages.zope-size
- python313Packages.zope-index
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-index
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- sbomnix
- python314Packages.dedupe
- python313Packages.dedupe

  :white_check_mark: 13 packages built:

- python313Packages.btrees
- python313Packages.zodb
- python313Packages.zope-index
- python313Packages.zope-security
- python313Packages.zope-size
- python313Packages.persistent
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-index
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.dedupe
- python314Packages.dedupe
- sbomnix

  :white_check_mark: 13 packages built:

- python313Packages.btrees
- python313Packages.persistent
- python313Packages.zodb
- python313Packages.zope-index
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-index
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix
