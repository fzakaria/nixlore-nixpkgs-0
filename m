From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: 2.0.0-unstable-2022-07-12 -> 2.0.0-unstable-2022-07-13
Date: Fri, 30 Oct 2026 21:57:05 +0000
Message-ID: <554504.c6534356178@nixpkgs.nixlore.dev>
In-Reply-To: <554504@nixpkgs.nixlore.dev>
References: <554504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554504#issuecomment-6534356178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554504`
Commit: [`c5878634f0a6777ec1e4711f614bafe22cff09cf`](https://github.com/NixOS/nixpkgs/commit/c5878634f0a6777ec1e4711f614bafe22cff09cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5878634f0a6777ec1e4711f614bafe22cff09cf..pull/554504/head))
Merge: [`b1e627071f381212c7815126095bfdffc1e60eb6`](https://github.com/NixOS/nixpkgs/commit/b1e627071f381212c7815126095bfdffc1e60eb6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41123863093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kimvdvjgkvidfgy07rlllarcwvk6m244-python3.14-beets-2.14.1 \
  /nix/store/s7wh8wv66maw893xs8i0qbprvj754bbl-python3.13-beetcamp-0.24.3-dist \
  /nix/store/dschgpzji870xln88w38bysc7170cl7b-python3.13-beets-2.14.1-dist \
  /nix/store/rfsj40shlzcq7czvz889hr7v5jf14svh-redlist-0-unstable-2026-01-30 \
  /nix/store/rw0fx66y45x8fpqgkmjm4zk3glha6zf3-python3.14-beets-2.14.1 \
  /nix/store/lrb3xfmf3dlz4csajpq9mp7z18g7jrcj-python3.14-beetcamp-0.24.3-dist \
  /nix/store/202ffmbyrjzjwr015ny2m63csqi41gsj-redlist-0-unstable-2026-01-30-dist \
  /nix/store/fg7sxr9baijdffpbmlm087128b9hz28p-python3.14-beets-2.14.1-dist \
  /nix/store/manrvmwgmdwqn4m167jyjkp9mamd4cqb-python3.13-beetcamp-0.24.3 \
  /nix/store/znijyjs000z5afdhr5qhqmw061x8pbv2-supergee-0-unstable-2023-11-21 \
  /nix/store/l2zxan7ha131xcala0rm2c14hbagg95r-python3.13-beets-2.14.1 \
  /nix/store/lrgzr5fmfg7s8zagjnmqm12a58hhpg6m-python3.14-beetcamp-0.24.3 \
  /nix/store/wyvzyngw7pn9rmf7kl68fynmqkfc5vbi-aacgain-2.0.0-unstable-2022-07-13 \
  /nix/store/iafhsm8mv9psnp4j354sb4bl57glccyw-python3.14-beets-2.14.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhap9ydi8ji4x4fp8dfmjw5d3rd02gl4-python3.13-beetcamp-0.24.3-dist \
  /nix/store/p023hm9q0zbnza5rp9i8j67mw1psg5zk-python3.14-beets-2.14.1-dist \
  /nix/store/dd9ipdms6bkbvsvc5mlfap91vy173xsv-python3.13-beetcamp-0.24.3 \
  /nix/store/ms8n58kgvxvf0rjgsr5vlljfavyzbg45-python3.13-beets-2.14.1 \
  /nix/store/kpm1pdlimm9hk5yfjiw3gy12anr1kar6-python3.14-beets-2.14.1 \
  /nix/store/m6bajpzr35pvm4rys47gkm4hv7z6l3np-aacgain-2.0.0-unstable-2022-07-13 \
  /nix/store/3xvbch4p9dwmmgjpjaw4p8iqcj7h522d-python3.14-beetcamp-0.24.3 \
  /nix/store/lr0wm5bn70a19y2ici8k5h678wp1ai0q-python3.14-beets-2.14.1-dist \
  /nix/store/bnp3vbmrv17zzmdjxxcz0bdp5v8db56y-python3.14-beets-2.14.1 \
  /nix/store/r5dl1cp0zl7kda5aj857j0lj090rmrkw-python3.14-beetcamp-0.24.3-dist \
  /nix/store/3b2md918x391p211gfpjq90hsypf10rl-redlist-0-unstable-2026-01-30 \
  /nix/store/fnshivfndx8ldd33mzb14kz8k90pp6qv-redlist-0-unstable-2026-01-30-dist \
  /nix/store/977nxq59vj8rpk6rcv8ww1z6wy5javb1-python3.13-beets-2.14.1-dist \
  /nix/store/lbv4ak9hdxlc595p5zwrwfgpgy1lvrh6-supergee-0-unstable-2023-11-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sc8drmya05izl9x8cany240jgi78ix4l-redlist-0-unstable-2026-01-30-dist \
  /nix/store/vnb070f1yr69fz28zjbyzirnhp084rs8-redlist-0-unstable-2026-01-30 \
  /nix/store/01jn8gz3zgdgx4nhp1ana3p5z1rfgqv4-python3.13-beets-2.14.1-dist \
  /nix/store/bysxqc3h8vlf9l0swma7wzx3bd22c4dm-python3.14-beets-2.14.1 \
  /nix/store/dssmy7lws41njk0c997iyxzaqyd6017a-python3.14-beetcamp-0.24.3 \
  /nix/store/hqvs390g54aznd9pi18wq7pphnmkhb0b-python3.14-beets-2.14.1 \
  /nix/store/v2vli98z2pyx5sz3gy2p0aspgipmyg2x-python3.14-beetcamp-0.24.3-dist \
  /nix/store/scsyqkld2f4i74l9fk9ixk5qmnszpzc6-python3.13-beetcamp-0.24.3-dist \
  /nix/store/6zf87p0g2lb3n5mshg2lwpm7qv8sbx7f-python3.14-beets-2.14.1-dist \
  /nix/store/ms5h1z724ph6nkbhmc18jprqwsa4ks39-python3.13-beetcamp-0.24.3 \
  /nix/store/8aqfvd0x66dpwdxhcd3avy7w2xgl5rcs-python3.14-beets-2.14.1-dist \
  /nix/store/0xz1i1zsz09h6sfn2da05ci9jawbzg2l-aacgain-2.0.0-unstable-2022-07-13 \
  /nix/store/a4awk8i3fwlyc1jvsbmhq0x3g32x6xzp-python3.13-beets-2.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- aacgain
- python313Packages.beets
- beets
- python314Packages.beets
- redlist
- supergee
- python313Packages.beetcamp
- python314Packages.beetcamp

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- aacgain
- python313Packages.beets
- python313Packages.beetcamp
- beets
- redlist
- supergee
- python314Packages.beets
- python314Packages.beetcamp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- aacgain
- beets
- python313Packages.beetcamp
- python313Packages.beets
- python314Packages.beetcamp
- python314Packages.beets
- redlist
