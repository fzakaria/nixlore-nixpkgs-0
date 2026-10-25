From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypresence: 4.6.1 -> 4.6.2
Date: Sun, 25 Oct 2026 05:29:35 +0000
Message-ID: <542575.c6393928723@nixpkgs.nixlore.dev>
In-Reply-To: <542575@nixpkgs.nixlore.dev>
References: <542575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542575#issuecomment-6393928723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 542575 --eval local`
Commit: [`99ca487ba836de5d6bdfc2c4da9c3dd684c5e77e`](https://github.com/NixOS/nixpkgs/commit/99ca487ba836de5d6bdfc2c4da9c3dd684c5e77e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99ca487ba836de5d6bdfc2c4da9c3dd684c5e77e..pull/542575/head))
Merge: [`d4abe3c32f03d419d84d0d0978c3531b28734c9c`](https://github.com/NixOS/nixpkgs/commit/d4abe3c32f03d419d84d0d0978c3531b28734c9c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40161761885/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3j5l4z36a0vrsgkdxcml8r78x5l103a-python3.14-pypresence-4.6.2-dist \
  /nix/store/vwga6p91cifjm3x3fn4drf58nzxgn9qi-quodlibet-xine-full-4.7.1-dist \
  /nix/store/vvqasqz74y8walxkknfqxj6hqp4hsfpg-quodlibet-xine-full-4.7.1-doc \
  /nix/store/mjjsl5g9f67m35hvghpgh26pryfp89cv-skytemple-1.8.4 \
  /nix/store/mzzzhlw8ikk50hvk8gqhyi261abzjh3d-python3.14-pypresence-4.6.2 \
  /nix/store/117p6x1k74ahdfh9wk9h5cr81jx9g7v3-skytemple-1.8.4-dist \
  /nix/store/hcj0cz12p1zyfqlhcnszcpxrkr3p6f9j-jellyfin-mpv-shim-3.1.0-dist \
  /nix/store/b47jwrwapdygc2qbdmzvf696gd8f8j74-lutris-0.5.22 \
  /nix/store/l7059hn7vky1va21d3lrilh90mm0aryf-tauon-13.0.0 \
  /nix/store/9lcicvnmf6x0bk8hz8jhrbdp29fbw6iz-quodlibet-full-4.7.1-dist \
  /nix/store/b4k3r6mhd11251v3fg30raaj0alhsnpj-quodlibet-xine-full-4.7.1 \
  /nix/store/cjgaqk9ihs751yqb7zb9xvqjqkl356mv-python3.13-pypresence-4.6.2 \
  /nix/store/kj8dpxmdy1wfg5mqiikjwlbfr4vqs0n5-quodlibet-full-4.7.1-doc \
  /nix/store/zfmy9a2ycmr9j594v0azxysgzza3jkbx-lutris-unwrapped-0.5.22 \
  /nix/store/g88k3k4f9c5dsrss69gmnska01mssa00-lutris-0.5.22 \
  /nix/store/5hcgqs3cilypb783hkf6mqldpa10v0m0-python3.13-pypresence-4.6.2-dist \
  /nix/store/l5yfgxrh41f2lqn8c0lfh6ja8zki7i42-quodlibet-full-4.7.1 \
  /nix/store/shw9hvsr7wc77nqgwg1wadzq9av3bzvd-tauon-13.0.0-dist \
  /nix/store/6wi6kk9xcvwhns4n0w9pqd81v99qxvya-jellyfin-mpv-shim-3.1.0 \
  /nix/store/n76m7zdfbrzph2d7i7g4ybgcb0hlbfx6-high-tide-1.5.0 \
  /nix/store/a8xdrp5k068g6a0q4mz9pvcysdi7ppqd-rare-1.10.11 \
  /nix/store/yfxw5qigxqjv8inyz9m0iix8x3m2bwxd-rare-1.10.11-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xnvknyqyb7jkpg3ja3ncqj4mz5ckb0ln-rare-1.10.11-dist \
  /nix/store/qps7a556n2h4ndynmp7k44g13akv6q8k-quodlibet-full-4.7.1-doc \
  /nix/store/r3rz92pb1m7yhxijd04syv69r0hmh3yr-quodlibet-xine-full-4.7.1-dist \
  /nix/store/7bxrqic9c78lckz69xpzzgnl2qhimpax-python3.14-pypresence-4.6.2 \
  /nix/store/j1506bs86csphkfirkz1vf3hai4pr1c5-quodlibet-xine-full-4.7.1-doc \
  /nix/store/jx4p92gn97ir89f1xcn7jsnhv2wyi1si-tauon-13.0.0-dist \
  /nix/store/8f4c75z2xk5202pgl3fn224xmr2n3hdl-high-tide-1.5.0 \
  /nix/store/c86f8lgahy4q4v2vcc14ig96imqhn2xp-skytemple-1.8.4 \
  /nix/store/v80qvwxbmfinkq9npzbadi3phdfl99va-quodlibet-full-4.7.1 \
  /nix/store/kl7wsyiah63jqbjzsg1wwwaa3p2rxfy1-tauon-13.0.0 \
  /nix/store/w9fkmr12bxz72xz4347jwmwgxyw092ab-python3.14-pypresence-4.6.2-dist \
  /nix/store/p1rxjhadzbi9380mnc9mlv40ql479ai0-python3.13-pypresence-4.6.2 \
  /nix/store/6jqjsm2c7ghv8xyl0gay05mm4y1gkbh4-jellyfin-mpv-shim-3.1.0-dist \
  /nix/store/jb410kwmaqc4wi8v1m410qbv132gd67k-skytemple-1.8.4-dist \
  /nix/store/vf7aw718c9l2s627f6694dszjnfxyq06-quodlibet-xine-full-4.7.1 \
  /nix/store/2hx1fivrcbcwxip4y50fp8kl89xfv2qk-quodlibet-full-4.7.1-dist \
  /nix/store/9dkf45352n5bnsdl17by5wysc9xfgl4a-python3.13-pypresence-4.6.2-dist \
  /nix/store/8l1z1x46ka9b477iqjciw6vfgha6akkl-jellyfin-mpv-shim-3.1.0 \
  /nix/store/kqsn4xdh8gd7jw29w4x5da0az0yd92rf-rare-1.10.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rmqk9ancqyv5bhmrcmnynbmjykbc1qsr-python3.13-pypresence-4.6.2-dist \
  /nix/store/5g7kxvh0cix3y2lmh6xc8l5spsl8505f-python3.13-pypresence-4.6.2 \
  /nix/store/nz4r5nn8g3aw2xb72jjs3l7l26x15w7g-python3.14-pypresence-4.6.2 \
  /nix/store/6n7jp9fqzq028cbbin2g30c90m5igj4m-python3.14-pypresence-4.6.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- high-tide
- jellyfin-mpv-shim
- lutris-unwrapped
- python313Packages.pypresence
- python314Packages.pypresence
- quodlibet-full
- quodlibet-xine-full
- rare
- skytemple
- tauon
- lutris-free
- lutris

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.pypresence
- python314Packages.pypresence
- high-tide
- quodlibet-xine-full
- quodlibet-full
- rare
- jellyfin-mpv-shim
- tauon
- skytemple

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pypresence
- python314Packages.pypresence
