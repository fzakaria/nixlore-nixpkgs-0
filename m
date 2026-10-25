From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.persistent: 6.8 -> 6.9
Date: Sun, 25 Oct 2026 16:37:00 +0000
Message-ID: <518595.c6400264696@nixpkgs.nixlore.dev>
In-Reply-To: <518595@nixpkgs.nixlore.dev>
References: <518595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518595#issuecomment-6400264696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518595`
Commit: [`ca8a9d635c280b314bf4e269fff2f83e6ec7196a`](https://github.com/NixOS/nixpkgs/commit/ca8a9d635c280b314bf4e269fff2f83e6ec7196a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca8a9d635c280b314bf4e269fff2f83e6ec7196a..pull/518595/head))
Merge: [`f2c9844569ee23f13d68b4029a3da8d0dd2d9e9d`](https://github.com/NixOS/nixpkgs/commit/f2c9844569ee23f13d68b4029a3da8d0dd2d9e9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40206628867/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nz5r34hd274akwf2v9jz3h98abm9vfj-python3.14-zope-security-8.3-dist \
  /nix/store/2xbim7h7l8msz1bcakxfmvpys4hhxy4a-python3.14-zope-size-6.0 \
  /nix/store/y9kfrqn9w2bfg35z5phlsma2vl5pk4b8-python3.13-zope-size-6.0 \
  /nix/store/4sylv35da6zy6vb0z5a5vyb83zl24fhv-python3.14-btrees-6.5 \
  /nix/store/g6ypa2gry4rvvqbf9icqlz1g7hc4dgb0-python3.13-zope-index-8.0-dist \
  /nix/store/2q21c2pg4fiwisxa49dp4fkwsinpfgqq-python3.13-btrees-6.5-dist \
  /nix/store/ks7rmzjbypd8bxf4pkpwdcwialijgyrv-vulnix-1.12.5 \
  /nix/store/pprqisdqvy55j4h3f7dz4m80r9kyhy0p-python3.14-btrees-6.5-dist \
  /nix/store/f340yjckfv5ykf10xzvp0nq58lc4pvsr-python3.14-persistent-6.8-dist \
  /nix/store/7jd2p4gy6svag4cl4pqlkk6af9rqyih1-vulnix-1.12.5-doc \
  /nix/store/f7bmr2dry6yhz98n2w65hh4biykznib0-python3.13-zodb-6.3 \
  /nix/store/gfcbb25vfhggs6n1d6i0nhcv37i495wy-python3.14-zope-index-8.0 \
  /nix/store/5sbs70w2pr97971cyvp4lk6n9k4j9jcw-vulnix-1.12.5-man \
  /nix/store/lvx6r0hd57zjhcwbr7a7a3yk3pz0k4k9-python3.14-zope-size-6.0-dist \
  /nix/store/q9nnqcyva1gw939nlnpk2c1n6vd1c8gh-python3.14-persistent-6.8 \
  /nix/store/8g05pdnh4wpzb695vzsrwhh5k6g7mww6-python3.13-zope-security-8.3-dist \
  /nix/store/s8nrj77zcd0pk6ldsadvy9l13vp96bj9-python3.14-zodb-6.3-dist \
  /nix/store/r3jbspbpwnws27ynyz5d0pwldgcixdqz-vulnix-1.12.5-dist \
  /nix/store/bqzpvnwrykypghbfb9dinx4g36qq2xdz-python3.13-zope-security-8.3 \
  /nix/store/878mw24xgb5xarjh2yrdaqaxbfmxqkjz-python3.14-zodb-6.3 \
  /nix/store/d36kfyp7dymj97r25wip5013268p8ivg-python3.14-zope-security-8.3 \
  /nix/store/q23p3yvwqyv13z1y56s9r96zxj34rx6f-python3.13-persistent-6.8 \
  /nix/store/s3srvplafwd59rp91ilv8cc7s5hy49pg-python3.13-zope-size-6.0-dist \
  /nix/store/a90yr4dc6xbm4lm54kadfqm5ylni5yf6-python3.13-zodb-6.3-dist \
  /nix/store/1s8a9ws33kjv57g76lrvcccmrfz7z0n5-python3.13-btrees-6.5 \
  /nix/store/9wmrimh1zdxj2aasi4q88hkzh97zmg5d-python3.13-zope-index-8.0 \
  /nix/store/xaqfkp9nl5is62aizq3r9b51rdgx1spv-python3.14-zope-index-8.0-dist \
  /nix/store/ayl2bixy76r88n0gv30b7w4025w47av0-python3.13-persistent-6.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qymi0j2d3ksvyna1kr6i0ai1b4gavgq1-vulnix-1.12.5-doc \
  /nix/store/nmq1zgky9k2r7pwvy24s8asdvx4azj18-vulnix-1.12.5-man \
  /nix/store/8mmjkbrm8jga3dbyk039qic58m71mc76-python3.14-zope-security-8.3 \
  /nix/store/59y942zpk5q7ah6dc47p7gpr3v44zmga-python3.13-zope-size-6.0 \
  /nix/store/lha7nyqy1b6n049pavkk832jnn664751-python3.13-persistent-6.8-dist \
  /nix/store/ajlmz8ljys879w3a6gx1b8k5yp7brk6c-python3.14-persistent-6.8 \
  /nix/store/5x2cn298978013ch1a8vg4n2hfs0h2zx-python3.13-zope-security-8.3 \
  /nix/store/jdh23g11b6dsd0vi301hm7am9z597bal-python3.13-persistent-6.8 \
  /nix/store/4cwrybwxvv7y94cy0p14lwfch856mgy5-python3.14-persistent-6.8-dist \
  /nix/store/lls978ycawmq8misx7mbc12vkfn1x638-python3.14-zope-index-8.0 \
  /nix/store/ji3skb1p4sdfd2m319dn7pilq37kfsh1-python3.14-btrees-6.5-dist \
  /nix/store/bf5qcmcg132zyc8bpvz8smzzipk5kp5x-python3.13-zodb-6.3-dist \
  /nix/store/wf1qkl753kzik06b9zplqm6cyzj2wq06-python3.14-btrees-6.5 \
  /nix/store/s8hhb0g05kn6d60wynfp60dvq5mvivy8-python3.13-zope-index-8.0 \
  /nix/store/cjn55hf3an913bc6xjhc9i97wqblm7zw-python3.13-btrees-6.5-dist \
  /nix/store/3srwaadwlhaafb71hw6h3k4aal4yj8gl-python3.14-zope-index-8.0-dist \
  /nix/store/i00k1i43dzj7vlxwayqh60f69jv1j4pq-python3.13-zodb-6.3 \
  /nix/store/sj8j71r2d46ivlm5ipcnyhq8lpz10ibg-python3.14-zope-security-8.3-dist \
  /nix/store/lciqjkidbbfsw90rf8dxa4205s8jvsc0-vulnix-1.12.5-dist \
  /nix/store/yx3ggppvm12lkqbw0if8xm6rqgfyjn7i-python3.13-zope-size-6.0-dist \
  /nix/store/i48nrvnm4675185mk701dxvnqhmk4drq-python3.14-zodb-6.3 \
  /nix/store/xb08z21pnjlir6m6b9bn0ayhyp3lmwvd-python3.13-zope-index-8.0-dist \
  /nix/store/nifj94cy81kj45fgaylhgz1m87jdc3ch-python3.13-zope-security-8.3-dist \
  /nix/store/0ya0xri3xs1ygrfyxzfkpsklc1lrsd7g-vulnix-1.12.5 \
  /nix/store/pwfar292rg7kk7xvhja0fz3wy34divr8-python3.14-zope-size-6.0-dist \
  /nix/store/88261vyxqqiawf9h2vcavy6x3a869wr4-python3.13-btrees-6.5 \
  /nix/store/y1lks0k1ph0yxhjvdppj4lpgxhwjqq6k-python3.14-zodb-6.3-dist \
  /nix/store/7j8f28ni9svzfr7xgh72s5kv3pd0hjn4-python3.14-zope-size-6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ribdy30ryh2z7231yc4hby7pw67mpw9-python3.13-zope-index-8.0 \
  /nix/store/afxycyq5w486yr0pk0hivdkwrnf505yh-python3.14-btrees-6.5-dist \
  /nix/store/vivqyd4ffn5pchmrg8yfj9ypfqkgcn89-vulnix-1.12.5 \
  /nix/store/gn71wsfksry66hcsv33hiydiprp7rzpv-python3.13-zope-size-6.0 \
  /nix/store/ihw738fskdyq9xyy1js9m5ngf5z3dd2l-python3.13-zodb-6.3-dist \
  /nix/store/hp3a9fwdvpbaxs20sdrv51c8igx6gy71-python3.13-zope-security-8.3 \
  /nix/store/10jcchz49i2abkzzr473cg4f48w5wdrs-python3.14-zope-index-8.0-dist \
  /nix/store/q1kc7aw6irwj8haj2mi67dryj313c8kn-python3.14-zodb-6.3 \
  /nix/store/ir69cfpzq12w0fcznsa8wvylvhf832ww-python3.14-zodb-6.3-dist \
  /nix/store/v54qnkkqdqpd0ljchjswfh6r3ynkngq0-python3.14-zope-security-8.3 \
  /nix/store/990hb5fbximr53q5mn0jf9l1cj7bkzha-python3.14-zope-size-6.0 \
  /nix/store/np7c6x4zfkl6hd0545w5dx69v0g0lqc1-python3.14-btrees-6.5 \
  /nix/store/91s5kwdqkah9gpp4mbgxbgy3l2k4hdzw-python3.14-persistent-6.8-dist \
  /nix/store/sz3d7q9s3kslkflcx9nfg9m1fp16w1m7-python3.14-zope-security-8.3-dist \
  /nix/store/mzkyavjiyyq3ny551v18yzmwg4wz8q6m-vulnix-1.12.5-doc \
  /nix/store/83g166ny5qaah4jvcqz0sb49i4917n1x-python3.13-btrees-6.5-dist \
  /nix/store/nia1zkazi3r4n43iqpgx81bq56k3ip9q-python3.13-persistent-6.8 \
  /nix/store/04ib4xqgfgxsflwmypg437cmhar79jr1-python3.13-btrees-6.5 \
  /nix/store/6grk6qvrhfdxgzrvh17g048dbf6x0bl1-python3.13-zope-security-8.3-dist \
  /nix/store/pjyvhgy6wrssaswx09y1j32w6kgpv58g-vulnix-1.12.5-dist \
  /nix/store/85mclyqy90x2h61iqp9n0p0xb024p88s-python3.13-zope-size-6.0-dist \
  /nix/store/8q33pa2xgrp0c35mvv1nl3qisv6bx41m-python3.13-zope-index-8.0-dist \
  /nix/store/aj5qlv2d2wpj358lhxasg966hdy1nnwv-python3.13-persistent-6.8-dist \
  /nix/store/rzhcas3wbca78nc239z9bqich9445irh-python3.14-zope-size-6.0-dist \
  /nix/store/gal2260f31dzxjgd5h96cqak92z201a7-python3.14-zope-index-8.0 \
  /nix/store/bhzgv97ji2byjzln8lz4jfg3sa30brcd-python3.14-persistent-6.8 \
  /nix/store/04xz45a1xgbykxxjih4fvsczdlkfp99s-python3.13-zodb-6.3 \
  /nix/store/gfi5bw7mias00nhqvz3lns1jvv8zrazb-vulnix-1.12.5-man
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- sbomnix
- python313Packages.dedupe
- python314Packages.dedupe

  :white_check_mark: 13 packages built:

- python313Packages.btrees
- python313Packages.zodb
- python313Packages.zope-index
- python313Packages.persistent
- python313Packages.zope-security
- python313Packages.zope-size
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
- python313Packages.dedupe
- python314Packages.dedupe

  :white_check_mark: 13 packages built:

- python313Packages.btrees
- python313Packages.zodb
- python313Packages.zope-index
- python313Packages.persistent
- python313Packages.zope-security
- python313Packages.zope-size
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
