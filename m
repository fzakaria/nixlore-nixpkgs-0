From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.niapy: 2.6.1 -> 2.7.0
Date: Mon, 20 Jul 2026 13:47:31 +0000
Message-ID: <543852.c5022969697@nixpkgs.nixlore.dev>
In-Reply-To: <543852@nixpkgs.nixlore.dev>
References: <543852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543852#issuecomment-5022969697
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543852`
Commit: [`5680c01dbb3f972d3c797afee41f3d6122c49fc3`](https://github.com/NixOS/nixpkgs/commit/5680c01dbb3f972d3c797afee41f3d6122c49fc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5680c01dbb3f972d3c797afee41f3d6122c49fc3..pull/543852/head))
Merge: [`39124a02aefd67134ae6b8182af1950f6ad7e12c`](https://github.com/NixOS/nixpkgs/commit/39124a02aefd67134ae6b8182af1950f6ad7e12c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29747246350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/57ms12pv61jf8l5ax9h21pk4rsqrzz16-python3.14-niaaml-2.2.1-dist \
  /nix/store/phf91qf629rqxxriagyc5dya15hirqbi-python3.13-niapy-2.7.0 \
  /nix/store/nx7xfswl5bf1lfnzdba2h8vxrl32przl-python3.14-niapy-2.7.0-dist \
  /nix/store/4hvqywa1qb4l1wz4kzmvjbkcjd10h37k-python3.14-niaclass-0.2.4-dist \
  /nix/store/0bnfkycg0nlg78zw4vj5a8c51sv19bqy-python3.13-nianet-1.1.4-dist \
  /nix/store/bgbwkxg5gvnr7jd5gdx5g7x5205pcccd-python3.14-nianet-1.1.4-dist \
  /nix/store/fqfq3cg6nwqf0zrblqigqfrm6hca0iwl-python3.14-niaclass-0.2.4 \
  /nix/store/m5haanvarvm1a78j8c303l9yaclglg1c-python3.13-niaaml-2.2.1 \
  /nix/store/v6cxs52yibnpnwfy5y4nkwwsmqn5444q-python3.13-niaclass-0.2.4-dist \
  /nix/store/z24hsk7z2a9jj6w1cxs7g7smx4fs67g7-python3.13-niaclass-0.2.4 \
  /nix/store/89lhyhv2ckwicrcywf8007sif5xzjj6q-python3.13-niaaml-2.2.1-dist \
  /nix/store/79vdlaqsanc74sjy821icvrkpbccrqwr-python3.14-niapy-2.7.0 \
  /nix/store/j0qvhl3y1fyrh26ny485mkmpq87gr87p-python3.13-nianet-1.1.4 \
  /nix/store/a1wc78qd8cck8m9s1fvm06r2kpxxj3ab-python3.14-niaaml-2.2.1 \
  /nix/store/n3vy4x3md2y4v95ckhpi2cg0ik3pj7m9-python3.13-niapy-2.7.0-dist \
  /nix/store/hl13bddwinwdvprlqbf534lm7z3w9i41-python3.14-nianet-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ps9dbh5r51xay453wagsmmp9iac3bc0s-python3.14-niaclass-0.2.4 \
  /nix/store/yg0ksql7pz34ilvjg6pd9vyp42h6xi1q-python3.14-niaclass-0.2.4-dist \
  /nix/store/pysx2pwp7w8mrvkvmd661ww2s8sj6919-python3.13-niaclass-0.2.4-dist \
  /nix/store/xc9b2rzv6jcpl9j4qx2dl2kkx9a5kjir-python3.13-niaaml-2.2.1 \
  /nix/store/apybc5zw99zi7nlrmhcry64qmxn2r014-python3.13-niapy-2.7.0 \
  /nix/store/48183c61xq64gih6wwn33v0fhlcwj3g7-python3.13-niaclass-0.2.4 \
  /nix/store/xx0xkp1haxcv9fb91jn9hgxhhny4g0hf-python3.13-niaaml-2.2.1-dist \
  /nix/store/mb4b7msrajh75cm4dqk278lwgl1dcbz9-python3.14-nianet-1.1.4 \
  /nix/store/y2iw7p0hcf3c6a97n7zhv6pb7g67yd81-python3.13-niapy-2.7.0-dist \
  /nix/store/s4ayrdd811z72i8gyh5h70g9a1a12qvl-python3.14-niapy-2.7.0 \
  /nix/store/1wfwplygijsjamws5cdqcrd1i34psji0-python3.13-nianet-1.1.4-dist \
  /nix/store/9ggrdkb5mg3qs1m4g0cdzsw7dhlg4ry9-python3.13-nianet-1.1.4 \
  /nix/store/0w8qpvmlqz15v4ya0ry8azkgyirpkdac-python3.14-niaaml-2.2.1 \
  /nix/store/b9f0rpqvhjzlq78fra66prklyfjdf7mz-python3.14-nianet-1.1.4-dist \
  /nix/store/npvhz1n9xzc34fhzm5cy25wz561ayrmp-python3.14-niaaml-2.2.1-dist \
  /nix/store/g5knjqhf08wk3ys1s02zafxpfv6css86-python3.14-niapy-2.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l8yw7zcm1aqyd6fmzs9n4y4pyj77ws1q-python3.13-niaclass-0.2.4 \
  /nix/store/nf3v3gf3bm5mfmjd22d05s1bg5vrw9la-python3.13-nianet-1.1.4-dist \
  /nix/store/rwm2bfbb773xbfanl574sk05bgjjm1pj-python3.13-niaaml-2.2.1-dist \
  /nix/store/8s161dsjscs5mi1k6sfzkxin5mkkx054-python3.13-niapy-2.7.0-dist \
  /nix/store/wkxkca2ms437wknwsfhia07ircfnnkz2-python3.13-niapy-2.7.0 \
  /nix/store/hg7f7snrjys97sijaxpzlmx2zgw32jz7-python3.14-niaaml-2.2.1-dist \
  /nix/store/qlwgifvkiqbgvrangy2c2v5x9ha3c4bd-python3.14-nianet-1.1.4-dist \
  /nix/store/wm8jg4gnbk9hbapc6rl1jc00jg7kdd1i-python3.13-nianet-1.1.4 \
  /nix/store/4jgzwkr2wm0ipxvjdl1vanxkm64dzgcs-python3.14-niaclass-0.2.4-dist \
  /nix/store/bppysc1g1l1dnra0gqfkpbx133xh7378-python3.13-niaclass-0.2.4-dist \
  /nix/store/cxpivhgszs6khp8am25jfhjz7lls34i3-python3.14-nianet-1.1.4 \
  /nix/store/w189q5wdlc0xzilbf4cfxikm3zprfn5b-python3.14-niapy-2.7.0-dist \
  /nix/store/zyx1vm7ybi7603f9ssn7glwk0zzw5r7m-python3.14-niaclass-0.2.4 \
  /nix/store/9ms14xzyb32fzhxfi0qwnk465sv3a3rd-python3.14-niapy-2.7.0 \
  /nix/store/z6kjpfiwz1nv96brisdv7yhh3hv492l1-python3.14-niaaml-2.2.1 \
  /nix/store/5ss2wn9zfg6p8nsv7nx883j51s1abpr4-python3.13-niaaml-2.2.1
```
---
### `x86_64-linux`
:x: 2 packages still failing to build (also failed on master):

- python313Packages.niaarm
- python314Packages.niaarm
:white_check_mark: 8 packages built:

- python313Packages.niaaml
- python313Packages.niaclass
- python313Packages.nianet
- python313Packages.niapy
- python314Packages.niaaml
- python314Packages.niaclass
- python314Packages.nianet
- python314Packages.niapy

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- python313Packages.niaarm
- python314Packages.niaarm
:white_check_mark: 8 packages built:

- python313Packages.niaaml
- python313Packages.niaclass
- python313Packages.nianet
- python313Packages.niapy
- python314Packages.niaaml
- python314Packages.niaclass
- python314Packages.nianet
- python314Packages.niapy

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- python313Packages.niaarm
- python314Packages.niaarm
:white_check_mark: 8 packages built:

- python313Packages.niaaml
- python313Packages.niaclass
- python313Packages.nianet
- python313Packages.niapy
- python314Packages.niaaml
- python314Packages.niaclass
- python314Packages.nianet
- python314Packages.niapy
