From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccmakedep: 1.0.4 -> 1.0.5
Date: Sat, 24 Oct 2026 22:20:19 +0000
Message-ID: <542199.c6390253819@nixpkgs.nixlore.dev>
In-Reply-To: <542199@nixpkgs.nixlore.dev>
References: <542199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542199#issuecomment-6390253819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542199 --eval local`
Commit: [`10798017a0d11c81754dbca710e87cf7cfa786f6`](https://github.com/NixOS/nixpkgs/commit/10798017a0d11c81754dbca710e87cf7cfa786f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10798017a0d11c81754dbca710e87cf7cfa786f6..pull/542199/head))
Merge: [`d9c173a9630f532e0e2f114200107076fa94e6c6`](https://github.com/NixOS/nixpkgs/commit/d9c173a9630f532e0e2f114200107076fa94e6c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136013877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0z00jpq10x2983kvdj58aq3ybki8m4lr-oneko-1.2.6 \
  /nix/store/ccdqn1kgrblb6v60jmwzv83jkzz6fhd6-xskat-4.0 \
  /nix/store/7qcgmrn6s6l5ddsfkx0pgmls7p1fv8b0-mlvwm-0.9.4 \
  /nix/store/rkmf3rxp6i9jrvy3axbyjqd5qlgg2kgd-xxkb-1.11.1-man \
  /nix/store/6ffj8nfjac478prgf8cpgx5pj6hgzaf3-x2goserver-4.1.0.5 \
  /nix/store/lpv6isg7662hjpycxjjrqjsy626gbf37-nas-1.9.5 \
  /nix/store/a6axmsxcngwrfpww6bzhyjwrdrs04hjj-xxkb-1.11.1 \
  /nix/store/m7yfgf6r45b9v395zkqmh5vqmd7q20zb-xlife-6.7.5 \
  /nix/store/wqsjih10jq3203ql1dbvzmw4hh0ih547-x2goclient-4.1.2.3 \
  /nix/store/hrbm9wcik6y56ahj70ck2wb9hcl6ysw1-x11docker-7.8.0 \
  /nix/store/lnwgwf4b567gzk4gv0xyi2fzx5hnv16l-xcruiser-0.30 \
  /nix/store/jikzw7lrkw9hspszk3nziik81g8izvmi-koules-1.4 \
  /nix/store/fh5n6xpchpxnh05b7hg6nwn0a5v8gcq2-xzoom-0.3 \
  /nix/store/k135z90y1bqghrs48s5f9qvjfx49wiah-xmountains-2.15 \
  /nix/store/gxf8whfallm2dw39zcfadc8qyl3li4yc-vncrec-0.2 \
  /nix/store/akx69r5w5485pq4ydmms95kyn0fxxrjx-gbsplay-0.0.103 \
  /nix/store/2jawxh5d6ydjwnzww38kvhhjd25x7ql2-gccmakedep-1.0.5 \
  /nix/store/ssr44v1hycp8al9h5wa4w2l9rbm0yx9y-nx-libs-3.5.99.26 \
  /nix/store/dz31w4c22sy53m91dsva66v5kgssd5h5-xearth-1.1 \
  /nix/store/j9nla2vgqaz0gl8j6z7k18w2s8hqlabv-xautolock-2.2-7-ga23dd5c \
  /nix/store/1dzn7dflc2q9bmgivcbm6sp8cvwxdsnj-caffeine-ng-4.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7nl4549s4wb7g1qzsyxmfvbrjkz7cs1-gccmakedep-1.0.5 \
  /nix/store/mc66vfz12a88rsn8zyh3rp9cdj9yipvx-nx-libs-3.5.99.26 \
  /nix/store/qx74n638dcvi7r857zjiqqv2qhalyrvr-xzoom-0.3 \
  /nix/store/scja5jbnhkb6z0clq0azavxylfqk7glr-x11docker-7.8.0 \
  /nix/store/gkx6bj6d112w91qw20l6mg70mfpbdyrq-x2goserver-4.1.0.5 \
  /nix/store/8c1yhwcp4pccb4q2m5i5872kphdkijzx-mlvwm-0.9.4 \
  /nix/store/f9svbnqw535w14s5czqh75bv2qf8m97g-vncrec-0.2 \
  /nix/store/dj0pz24kci6wph27gy7x2d5mcikwms03-gbsplay-0.0.103 \
  /nix/store/3l2r170k87a8a2ywinbzip6dqpccw77f-caffeine-ng-4.3.2 \
  /nix/store/jkwh1wfxd855v3gf7kl2b3vmpzafgs8x-xxkb-1.11.1 \
  /nix/store/2hxvdyvqp7bjxja7yfppzpgbz009lb2i-koules-1.4 \
  /nix/store/1x26yjb4ivvg32y7m7d0f8h9kf3p9y54-xxkb-1.11.1-man \
  /nix/store/vnzg33s4p9854wmdgywi4zqbc9kzm05n-oneko-1.2.6 \
  /nix/store/rklbpx8afr1y020rrv0zqzpywhgislgq-xcruiser-0.30 \
  /nix/store/c1bn4nqilzs3j3j915cqngyr3j9rdpjn-xearth-1.1 \
  /nix/store/5jp5lllwqw10zsw19mlvxhrx429rpcjd-xmountains-2.15 \
  /nix/store/xdkziaccarqb3v0lddlfb88ygdcxldv8-xskat-4.0 \
  /nix/store/if89rxx70jgazrdic5fbb7c856fwn3s4-xautolock-2.2-7-ga23dd5c \
  /nix/store/nfqsihk30l3g2y93r4scv8i27kf92j73-xlife-6.7.5 \
  /nix/store/0qp1b66vp51jnb178gvqck2hfgz38i5f-x2goclient-4.1.2.3 \
  /nix/store/grs60pdbiin4fnwbs3ywrkdzqr6zfw1w-nas-1.9.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69drjxh3k2nn6c1q20ng349xbljqx75l-xearth-1.1 \
  /nix/store/h9a49ycal7h29f7b2abf546rwc2nis9f-gccmakedep-1.0.5 \
  /nix/store/irx5plflz9kq0pcn8sk2ai7lsl4gvdhn-xskat-4.0 \
  /nix/store/qnswjrg0c53f2q2qnpa0dpaicpdy66cm-oneko-1.2.6 \
  /nix/store/b964fph9qvdfx6plzn80vfi3bwwj03c5-xmountains-2.15
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- gccmakedep
- gbsplay
- mlvwm
- nas
- nx-libs
- oneko
- vncrec
- koules
- caffeine-ng
- x2goclient
- xautolock
- xcruiser
- xearth
- xlife
- xmountains
- xskat
- xxkb
- xzoom
- x2goserver
- x11docker

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- gccmakedep
- koules
- mlvwm
- nas
- nx-libs
- oneko
- vncrec
- gbsplay
- caffeine-ng
- x2goclient
- xautolock
- xcruiser
- xearth
- x2goserver
- xmountains
- xskat
- xxkb
- xzoom
- xlife
- x11docker

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- xlife

  :white_check_mark: 5 packages built:

- gccmakedep
- oneko
- xearth
- xmountains
- xskat
