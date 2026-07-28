From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lazrs: 0.8.1 -> 0.8.2
Date: Tue, 28 Jul 2026 09:08:08 +0000
Message-ID: <546587.c5102151647@nixpkgs.nixlore.dev>
In-Reply-To: <546587@nixpkgs.nixlore.dev>
References: <546587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546587#issuecomment-5102151647
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546587`
Commit: [`f4a77cf51845d8bf58d3792a7851de332687977c`](https://github.com/NixOS/nixpkgs/commit/f4a77cf51845d8bf58d3792a7851de332687977c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4a77cf51845d8bf58d3792a7851de332687977c..pull/546587/head))
Merge: [`10206219eb062b1728d228dd21560f86dde29fe5`](https://github.com/NixOS/nixpkgs/commit/10206219eb062b1728d228dd21560f86dde29fe5)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30344628051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/x6sgdcwmna6rqqp5z7gz31sv5wjn28rb-python3.14-py3dtiles-12.1.1 \
  /nix/store/v283ppzg2899gbh6s46y955ffyvhij5c-python3.13-lazrs-0.8.2-dist \
  /nix/store/zmpmjd8hkhg00idlhdlinn9j1vm8p4br-python3.14-lazrs-0.8.2-dist \
  /nix/store/f9piha9xs12rq7wp9fz0fqqharp82kxq-python3.13-laspy-2.7.0 \
  /nix/store/j43kjhgp85ypq83d571ypg0dc2417fr2-python3.14-py3dtiles-12.1.1 \
  /nix/store/2szazgr8xx06bfymw9l6wifw0j21li3x-python3.13-laspy-2.7.0-dist \
  /nix/store/fblg30m876gb4yg03i9iaqd3jgkm9vq0-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/zysbypxhba7iix2n2wv4q0miawgmfvk6-python3.14-lazrs-0.8.2 \
  /nix/store/alxkpanks772jvxspraypwna6vav6iiw-python3.13-py3dtiles-12.1.1 \
  /nix/store/9zkf2zg670i8rs07vq4b44dz8qnlvidy-python3.14-laspy-2.7.0 \
  /nix/store/gx7pxq50p8ndmq8qvh9qh7ga0w6whnz7-python3.14-laspy-2.7.0-dist \
  /nix/store/b60spjjrvwq8pgmad6jhvxq4xgicgi19-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/ffam29avpb1dm1czwckp3x64bmxd3584-python3.13-lazrs-0.8.2 \
  /nix/store/mi823g6q2hjpnyf9xsi6hpjgxd3yigap-python3.13-py3dtiles-12.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zsw8wicfq4xxsbys6jgsrrx5782aw7z0-python3.14-laspy-2.7.0 \
  /nix/store/b6h00sr3rrgpd16qryb2lz3apljfrimq-python3.13-py3dtiles-12.1.1-dist \
  /nix/store/fq5v8rhcc8gpzmxmrx3ynvishn23miwq-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/v8hwk3g874dgd4glvybp3kd6v57lxsyp-python3.13-laspy-2.7.0-dist \
  /nix/store/mv0gzi8q24vl46x3fjbh6ip2kkx3crya-python3.14-lazrs-0.8.2-dist \
  /nix/store/rscmwhq0rppra2z2w5c626fdw4fjwgkl-python3.13-laspy-2.7.0 \
  /nix/store/6likzw3ipbg1xfk1q3bywz2a8m51dkr7-python3.13-lazrs-0.8.2-dist \
  /nix/store/p5ixcks8fxmvimfpv027pg0pvgq3qgc2-python3.13-lazrs-0.8.2 \
  /nix/store/mxbhd6ab6dsm7f9wrlar3ka3531dcgjx-python3.14-py3dtiles-12.1.1 \
  /nix/store/lrqqqw5an7cihs5mi8z5jmr3yg9cvdz1-python3.14-lazrs-0.8.2 \
  /nix/store/ni9ic30ra8kxbxq0njyvs6qqsb4kakly-python3.14-py3dtiles-12.1.1-dist \
  /nix/store/mymm9bmybamvlwlb6axzvirvy9fggkcr-python3.14-laspy-2.7.0-dist \
  /nix/store/qfkxrcgk622fk80wg22sls4fph2d0xq8-python3.13-py3dtiles-12.1.1 \
  /nix/store/d8jk86xx09r8mkbsh0d9z5jd3yf3qjm9-python3.14-py3dtiles-12.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/vpcmdrr2nb3wg51fv540fxgc69hygssh-python3.13-laspy-2.7.0-dist \
  /nix/store/9qiw0k0zjpianx01mrar6yj97bp27l75-python3.14-laspy-2.7.0 \
  /nix/store/2ybqqf3di541rc4rrz3dls4hr6ajfklc-python3.14-lazrs-0.8.2 \
  /nix/store/mhz3nzfdqk0scz25kiqylgxssqm21hrr-python3.13-lazrs-0.8.2-dist \
  /nix/store/4vvs8pad6l93x0x5nas9wsd29pr5gik5-python3.13-laspy-2.7.0 \
  /nix/store/mrf65nn1ppr2byyszkdvqx1q1fxbhg3k-python3.13-lazrs-0.8.2 \
  /nix/store/c3pfi3dgwqgz5r760s4fgbdv2l6wx7g6-python3.14-laspy-2.7.0-dist \
  /nix/store/kfazmagayqk81j49x1zs5cfghxglmzqp-python3.14-lazrs-0.8.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- py3dtiles
- python313Packages.laspy
- python313Packages.lazrs
- python313Packages.py3dtiles
- python314Packages.laspy
- python314Packages.lazrs
- python314Packages.py3dtiles

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- py3dtiles
- python313Packages.laspy
- python313Packages.lazrs
- python313Packages.py3dtiles
- python314Packages.laspy
- python314Packages.lazrs
- python314Packages.py3dtiles

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.laspy
- python313Packages.lazrs
- python314Packages.laspy
- python314Packages.lazrs
