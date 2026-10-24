From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] music-assistant: 2.10.6 -> 2.10.8
Date: Sat, 24 Oct 2026 15:37:53 +0000
Message-ID: <576995.c6386119941@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995#issuecomment-6386119941
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d77a8b6`](https://github.com/Defelo/nixpkgs-review-gha/commit/d77a8b6d1a182c246dab4cd472b82377a904f9cd))

Command: `nixpkgs-review pr 576995`
Commit: [`285aab291808221ee7e6abdbfb609efcfe1f3af0`](https://github.com/NixOS/nixpkgs/commit/285aab291808221ee7e6abdbfb609efcfe1f3af0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/285aab291808221ee7e6abdbfb609efcfe1f3af0..pull/576995/head))
Merge: [`4c0fc8e07e7f2b0afa7712569af486a70319a0df`](https://github.com/NixOS/nixpkgs/commit/4c0fc8e07e7f2b0afa7712569af486a70319a0df)

Triggered by @DerDennisOP (52411861)
Logs: https://github.com/DerDennisOP/nixpkgs-review-gha/actions/runs/40102417316/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/sh75zkz0v7bp51ilqzr65iyykma9gg55-music-assistant-2.10.8 \
  /nix/store/7cmvd2ji9p4pl0k0kqjwmgh91hcqlrb8-python3.14-aiosendspin-mpris-2.1.1 \
  /nix/store/caqirmkcpxyq2pfq4xq17lbifmr5x18s-python3.14-aiosendspin-10.2.1 \
  /nix/store/bxnqi3k03m3xaggdxfkavg236g921z4b-python3.14-aiosendspin-10.2.1-dist \
  /nix/store/xwv9sx6ak79fbv9bg8w4jxrfl9b4abv3-ledfx-2.2.1-dist \
  /nix/store/qm63simpg5jzwfwmpavas684qmffdkd4-python3.14-sendspin-8.0.0 \
  /nix/store/wf3wkx2r706xb28g40yxrdj7fz2avqxc-python3.14-aiosendspin-mpris-2.1.1-dist \
  /nix/store/iyq6zv4ijvlxi623zzsbfqpbq4mfyg29-python3.13-aiosendspin-10.2.1 \
  /nix/store/31lv9gsr08v70f1dcsj5pr80cs4hfa22-python3.13-aiosendspin-10.2.1-dist \
  /nix/store/3akm323xdpgy69bhvl5g5xl2y1sk3khn-airplay-cli-0.5.8 \
  /nix/store/pkw8sl6rpnh4ipgazbiifqmf6blcnsif-python3.13-aiosendspin-mpris-2.1.1-dist \
  /nix/store/7qkmylc70qkkffsja0vi5rmv8jz2dy2h-python3.13-aiosendspin-mpris-2.1.1 \
  /nix/store/wlmp1w0s33jf45g5ak9jwax6817j4d32-python3.14-sendspin-8.0.0-dist \
  /nix/store/4z0fbqwpx87lw6vkmb9rvnaivfp7zq84-ledfx-2.2.1 \
  /nix/store/0nbjpqxbkzp0qfl8bfxrkb3badl3440c-music-assistant-2.10.8-dist \
  /nix/store/sk99bqaxsyqba5vj42yy4y3yg17vwgd6-python3.13-sendspin-8.0.0-dist \
  /nix/store/0xcmi36xicsg4xr6xpi858s8ja3bs8d4-python3.13-sendspin-8.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/3sq2l003ilf4jq9sqkdc3v4jq0n7m248-python3.14-sendspin-8.0.0-dist \
  /nix/store/v1ljrllzgs8zv6yqvmsr81nv5116d4gl-python3.14-aiosendspin-10.2.1-dist \
  /nix/store/ha3kf3r80h33yxswil6y8vr370bw71zl-python3.13-sendspin-8.0.0-dist \
  /nix/store/hm93r9gsr6id737wrmaw6wzpb0xiawyz-python3.13-aiosendspin-10.2.1 \
  /nix/store/n8fngy7fpqzdnllxc6yli36asbkmjlgf-airplay-cli-0.5.8 \
  /nix/store/47a3157s1brzfiwgjh4mambmwg9gfjp6-python3.13-aiosendspin-mpris-2.1.1-dist \
  /nix/store/m2lvhz7cmghq6mv52hm35xmczfagv96h-python3.14-aiosendspin-mpris-2.1.1 \
  /nix/store/ydfa0mkdmwrhmicvc8pbkmnr7fmkn59h-music-assistant-2.10.8 \
  /nix/store/y64pxvxzd53lgjib2lqkz13w0hwcy87j-python3.13-aiosendspin-10.2.1-dist \
  /nix/store/c5ncgb6y8n0njgiz9y42nbixfikcg0p1-python3.13-aiosendspin-mpris-2.1.1 \
  /nix/store/f2wbnlws2myjf5gi65wc2a1ngvx64m1g-python3.14-aiosendspin-10.2.1 \
  /nix/store/7gkf48jkkmaf8p3s6x048gzd96qnj0fs-python3.14-aiosendspin-mpris-2.1.1-dist \
  /nix/store/naayq8kflqszx37mpgwyp98hznhlcpwv-python3.14-sendspin-8.0.0 \
  /nix/store/4cgf6jz9sbfzk3w2mqj5is8gyh2lpmrz-music-assistant-2.10.8-dist \
  /nix/store/mdsg8fp90wwpwffvq86yg5ankf79yj5m-python3.13-sendspin-8.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/la65pxn261zl8k08jdpp6kavicwvaik6-python3.13-aiosendspin-mpris-2.1.1-dist \
  /nix/store/bzzac398zb3hvdrfapdkz3nvc6qi9jf5-python3.13-aiosendspin-mpris-2.1.1 \
  /nix/store/sz5689576r56fp8xgarzg89lhpwz2lvy-python3.14-aiosendspin-10.2.1-dist \
  /nix/store/3d7zrd8ay7d8dyyp12vn961vzdw9g35y-python3.13-aiosendspin-10.2.1 \
  /nix/store/k9rmca71j10wn4fds03nxdli1yhv4yr9-python3.14-aiosendspin-10.2.1 \
  /nix/store/15shd8m7mzvr3xfj92az5aqa9mlx100s-python3.14-aiosendspin-mpris-2.1.1 \
  /nix/store/nmmdylirzb8m6zv3yc0i6sjliiinq0id-airplay-cli-0.5.8 \
  /nix/store/hx4iag6pw59970l9ii4xanwilz55iswx-python3.14-aiosendspin-mpris-2.1.1-dist \
  /nix/store/drjj9f58na6n42jrk8vk2241vld1b72j-python3.13-aiosendspin-10.2.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- airplay-cli
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python313Packages.sendspin
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris
- python314Packages.sendspin
- ledfx
- music-assistant

---
### `aarch64-linux`
:x: 1 package failed to build:

- ledfx
:white_check_mark: 8 packages built:

- airplay-cli
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python313Packages.sendspin
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris
- python314Packages.sendspin
- music-assistant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- airplay-cli
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris
