From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dpcontracts: fix tests
Date: Tue, 07 Jul 2026 16:45:03 +0000
Message-ID: <539321.c4906178889@nixpkgs.nixlore.dev>
In-Reply-To: <539321@nixpkgs.nixlore.dev>
References: <539321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539321#issuecomment-4906178889
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539321`
Commit: [`b5108595f86aed52285a042837bb4cad791f7af3`](https://github.com/NixOS/nixpkgs/commit/b5108595f86aed52285a042837bb4cad791f7af3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5108595f86aed52285a042837bb4cad791f7af3..pull/539321/head))
Merge: [`1670c65c28a2e93cd8abbefbafb3d0d1369d8bf5`](https://github.com/NixOS/nixpkgs/commit/1670c65c28a2e93cd8abbefbafb3d0d1369d8bf5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28882869774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3w8yrlifydpdmfjp4d0jkhbq2zamq4zj-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/g3wb5awdjqmavpj5my2p3nqpm22mmydi-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/z3jrddswfbs59yii17lsiakmc61k3fxz-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/kyngpyfs88mgn79lagrdnpnqz2wdl1av-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/lamznbr2ppjyi0h2bz5qzlws8wc03g2s-python3.13-icontract-2.7.3 \
  /nix/store/0b3bfa5kfzl42lv7kri7vcgjh0l9bccp-python3.14-icontract-2.7.3-dist \
  /nix/store/n8m1bp4j7syzhzlfxk3xnji18fj7mx29-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/7z1rgi62i7m76k1h5sqgr8rflq4ib514-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/55in800na0xrxn4y9s3ci0215fxrzbfp-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/147bn0r24dmxbmy17wlk0s62gd6a7z86-python3.14-icontract-2.7.3 \
  /nix/store/vd3rirk08rrc82w12jyd63z3wny88h5h-python3.14-pysfcgal-2.2.0 \
  /nix/store/9rxsjixlhxqf2r69gai1hyfm325mpzp8-python3.13-icontract-2.7.3-dist \
  /nix/store/85924zr7bccpm46ra0mc56zpwgp46hf9-python3.14-pylddwrap-1.2.2 \
  /nix/store/mv4nh4h8fs87rw7pbk1j9j7pvaccdj3d-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/jq7f7nknvzipjbmwpakkdby56s48dqr8-python3.13-pylddwrap-1.2.2 \
  /nix/store/xl8l3cwyfny92ryfmz8axvpnysna162a-python3.13-pysfcgal-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5xm4r7a9jqjayl7s9nbkk48czyr25m9h-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/b8xw63c5wxapj0jniwrpqaspkdrp39ln-python3.14-icontract-2.7.3 \
  /nix/store/3zbqlb8hnswxgadqj2721q43sjch65si-python3.14-icontract-2.7.3-dist \
  /nix/store/qwl5yjim0icq83v0p90mhpwc80dwda4b-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/8arhxrvxhdqim9775hc8lzy10qrd99jx-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/i2800kr6capj4d3pr6ya1lx3yz9r7rjb-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/rd1rlwq7kp5xkx5pfdylhzzb77gi7xmb-python3.13-icontract-2.7.3 \
  /nix/store/1rs6lhpkd01k2b9jbxxf2l5yzj2k4556-python3.14-pylddwrap-1.2.2 \
  /nix/store/l9j3fzfq57c5f0m00kzbz77v7cyh4v3i-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/l76bx4qfiw7mhqx57mnghf4wh6838qp3-python3.13-pysfcgal-2.2.0 \
  /nix/store/pwmh476bjwngrlqr651ha7nj3wjyfwvw-python3.13-icontract-2.7.3-dist \
  /nix/store/ci13gwk9plzzmv7bhii76rrv62ykby9m-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/z73anvp7bjgnd8xggzqxj2ic1x8caf1a-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/a5589pcbgwcdiz66bh3aimps78bbqcf8-python3.14-pysfcgal-2.2.0 \
  /nix/store/mcs9bqrzk9dxzm6adxj0flgsngwz6pzy-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/wzj7fzwy5bswgh3a0kfikf5zf4dz04vz-python3.13-pylddwrap-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kvmzbkiwxyhc19pjjlf3352fn7g2ixvq-python3.13-icontract-2.7.3 \
  /nix/store/g2l01zssqfvfsgcvsps8xpzzg0cw72qb-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/0b9yz8xrj65gcd42wsvgs3i9qvjjdwk6-python3.14-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/8c0p8hqsa6yjpa10pifb88nai1ki8c2b-python3.13-pysfcgal-2.2.0 \
  /nix/store/xd5rx3smmkkvwrb5k5f877b3csrpncq5-python3.14-icontract-2.7.3 \
  /nix/store/8fbvlshs5c64mk4145xng0b8gmxjfly9-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/8q1l1zqddqqyksnjb6d0sj6ixfz3i79f-python3.13-icontract-2.7.3-dist \
  /nix/store/18sq3bhi50in718p69ar5ma7vdpc78gx-python3.14-icontract-2.7.3-dist \
  /nix/store/46ank92lb8719fzj0g05d76xg0b87j62-python3.14-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/742jviha9vn9b8bijpbmmlrs8ni62q9a-python3.14-pysfcgal-2.2.0-dist \
  /nix/store/1xf8ffagl05l8gb11myf191qbbv5g4n6-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/k9ipd0hi0vmcy283sfjp6qvghhg5da9c-python3.14-pysfcgal-2.2.0
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 6 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pysfcgal
- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pysfcgal
