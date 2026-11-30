From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bdffont: 0.0.41 -> 0.0.42
Date: Mon, 30 Nov 2026 00:58:46 +0000
Message-ID: <595129.c7265738869@nixpkgs.nixlore.dev>
In-Reply-To: <595129@nixpkgs.nixlore.dev>
References: <595129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595129#issuecomment-7265738869
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595129`
Commit: [`02b89bf80d25ae901d535a998e866fcffeb4b173`](https://github.com/NixOS/nixpkgs/commit/02b89bf80d25ae901d535a998e866fcffeb4b173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02b89bf80d25ae901d535a998e866fcffeb4b173..pull/595129/head))
Merge: [`11f8ce758e381dc5dbb7c351ebb59ece676135b8`](https://github.com/NixOS/nixpkgs/commit/11f8ce758e381dc5dbb7c351ebb59ece676135b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46327843094/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3dqlw6xxfi0y4vdifi0h2mhyp20xxa7-python3.14-pixel-font-builder-0.0.55 \
  /nix/store/km7dynpaw2zpa3q1gk0hb62jm5ma2z6p-python3.14-pcffont-0.0.33 \
  /nix/store/ljd1yjb6gf2mibm5gy5damax48fiblc3-python3.13-pcffont-0.0.33-dist \
  /nix/store/yqx6s1ncx3x3pm3hpkqsylpamg6vk0w9-python3.13-bdffont-0.0.42 \
  /nix/store/lanz3dg329krvm0igbfghr4qv5a2s4pz-python3.14-pixel-font-builder-0.0.55-dist \
  /nix/store/f8xk419mkwgzsr9b9ac7k5a534vx4abv-python3.13-bdffont-0.0.42-dist \
  /nix/store/gzybaypl35vi3bq60mi4mny53w50pj7n-python3.14-pcffont-0.0.33-dist \
  /nix/store/hpdhprhlmx1lryzm1n10mmk08hm126yd-python3.13-pcffont-0.0.33 \
  /nix/store/g36ng1q0lr6f7blyxjgr75kms3nmkqim-python3.14-bdffont-0.0.42 \
  /nix/store/17b2ybys5wrm9cjwfvslcs26z9ibnsa2-python3.13-pixel-font-builder-0.0.55 \
  /nix/store/drby2ngm8ggrwh42hav5zyfc953r1g4m-python3.14-bdffont-0.0.42-dist \
  /nix/store/65p20pflaljds4y196kis9slr4ivz91r-ark-pixel-font-2025.08.24 \
  /nix/store/sqfsk5qqrisj956891kak4rj1ngqg8vw-python3.13-pixel-font-builder-0.0.55-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld1yrny6b58j3mj3iwcrbd8y8sy7jk99-ark-pixel-font-2025.08.24 \
  /nix/store/whd1l222d04klcwl5j1iyb94rkkqd8jn-python3.14-pixel-font-builder-0.0.55-dist \
  /nix/store/ha0wfmrh90xw1b5lii4zrvc5pf927fi9-python3.14-pcffont-0.0.33-dist \
  /nix/store/p4cmi4r4lq3wqzwryy3qvw47a180qvjn-python3.14-pixel-font-builder-0.0.55 \
  /nix/store/5wj6idqns6h4b3gagsqd8skh3lm1vm08-python3.13-pixel-font-builder-0.0.55-dist \
  /nix/store/vvybi55rrhf2s03asbzsbjn324mb3jq6-python3.13-pcffont-0.0.33 \
  /nix/store/y0lbfvl19b8flsn39kpkvcadx714sxba-python3.13-bdffont-0.0.42-dist \
  /nix/store/4fhn5wnbvp9y2k73mjfqizy0l6nk552h-python3.14-bdffont-0.0.42-dist \
  /nix/store/x5nj7yax2g3qrixszv19ri6p95b4ynpn-python3.13-pcffont-0.0.33-dist \
  /nix/store/mrx374r0hcmvi2l5yx5cik3v3d0fjzra-python3.13-pixel-font-builder-0.0.55 \
  /nix/store/sdai3wsj72bbjj224p846gy93ywfxngf-python3.14-bdffont-0.0.42 \
  /nix/store/pcar0s9fz38bysd0sncmcpyx2h8gfmj6-python3.14-pcffont-0.0.33 \
  /nix/store/wc57pxyycsrypi969ybd5dzs16c8l9sq-python3.13-bdffont-0.0.42
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42gxb968fg2y6nwzyfiby069hz0l8c3y-python3.13-pixel-font-builder-0.0.55-dist \
  /nix/store/piakpa40izyrda50cprb2d9nalslqh2w-python3.14-pcffont-0.0.33 \
  /nix/store/h9say1cs522rvkmxzjg8vkp4rwk7h9f6-python3.14-pcffont-0.0.33-dist \
  /nix/store/2cahnn6gxfkvdsf6sa6gcghav2v9llrh-python3.14-pixel-font-builder-0.0.55-dist \
  /nix/store/6f8mxi9xdkysv6sir7kr8fxhdm38fng6-python3.14-pixel-font-builder-0.0.55 \
  /nix/store/vzi6lbxx006zjjsvmnhl2iwx8r2vf6vm-ark-pixel-font-2025.08.24 \
  /nix/store/vqmv85b3mq6xqv1sbgpf2ngvvz90px0i-python3.13-pcffont-0.0.33 \
  /nix/store/5kangdgg2h9q3b2l51y8xg0qmbl3ggh9-python3.13-pixel-font-builder-0.0.55 \
  /nix/store/3dd8br2pxbz7br47ms3bql6jd2cf9y4z-python3.14-bdffont-0.0.42-dist \
  /nix/store/rq5y1qwbs9qaby4kvfb1vs9jm07i1zk4-python3.13-bdffont-0.0.42-dist \
  /nix/store/xlbk82w906v6awhhfd0mhviwrpf7v802-python3.13-bdffont-0.0.42 \
  /nix/store/hk8s80zrdw20z3321w8f2bnwrazmsvk1-python3.13-pcffont-0.0.33-dist \
  /nix/store/ggsvqmhvd63sa1rd26rlzax81sgw44js-python3.14-bdffont-0.0.42
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.bdffont
- python313Packages.pcffont
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder
- python313Packages.pixel-font-builder
- ark-pixel-font

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.bdffont
- python313Packages.pcffont
- python314Packages.bdffont
- python313Packages.pixel-font-builder
- python314Packages.pcffont
- python314Packages.pixel-font-builder
- ark-pixel-font

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- ark-pixel-font
- python313Packages.bdffont
- python313Packages.pcffont
- python313Packages.pixel-font-builder
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder
