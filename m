From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colormath: 3.0.0-unstable-2021-04-17 -> 3.0.0
Date: Fri, 30 Oct 2026 20:15:19 +0000
Message-ID: <560153.c6532570750@nixpkgs.nixlore.dev>
In-Reply-To: <560153@nixpkgs.nixlore.dev>
References: <560153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560153#issuecomment-6532570750
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560153`
Commit: [`9589486287824bb48f4fa1f25eb5baa53b10e445`](https://github.com/NixOS/nixpkgs/commit/9589486287824bb48f4fa1f25eb5baa53b10e445) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9589486287824bb48f4fa1f25eb5baa53b10e445..pull/560153/head))
Merge: [`e1e001770b80f0bd065c3e2ba6720e8813710507`](https://github.com/NixOS/nixpkgs/commit/e1e001770b80f0bd065c3e2ba6720e8813710507)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41114246105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9ffkq30fs4kmbbs1583d7amgpvyjp2s-python3.14-colormath-3.0.0-dist \
  /nix/store/5wfbxmhzjpdxxdxyql467d4kpvc89da0-python3.13-color-operations-0.3.0-dist \
  /nix/store/m9x3qyrwh64d10g583zgw053ikyl4zwc-python3.13-colormath-3.0.0 \
  /nix/store/g8994lrckap938ik1c1g23i80rhqmwws-python3.14-colormath-3.0.0 \
  /nix/store/lak0y4n8p2pj5pga509gchgskjm7q2c7-python3.13-color-operations-0.3.0 \
  /nix/store/6lisnbpwcdznr5srf9mwdnjdj74yyh2f-python3.13-rio-tiler-9.4.7-dist \
  /nix/store/axybfr82xqv3z0lbsh0pba17w7avdaqv-python3.14-color-operations-0.3.0 \
  /nix/store/kkf84bi12kmvrl976qj8gkkv7nyigc1y-python3.13-rio-tiler-9.4.7 \
  /nix/store/xihwszf65wn1hs8v9dhi6px4xvwkjxlv-python3.14-rio-tiler-9.4.7 \
  /nix/store/dsbfd006nnw2xi5jr8jhzialabhwdhkr-python3.13-colormath-3.0.0-dist \
  /nix/store/gyp6pq5bi93rl0672fl709cis3ig1wn4-python3.14-rio-tiler-9.4.7-dist \
  /nix/store/k75a6936nbxqw06yjc1jw6kd9i9f0x26-python3.14-color-operations-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdwpmss8mahmkhpsakyn0cgrbj8b5qah-python3.13-color-operations-0.3.0 \
  /nix/store/i01hzm2c3lrdxsynad2hz3d0113s6rd2-python3.14-colormath-3.0.0-dist \
  /nix/store/m7hcr168iisc08sgp1bn4c7fkkx041z5-python3.13-colormath-3.0.0 \
  /nix/store/mpqgq7cd8xl04j3ff5ppi8jgf9hg8vaq-python3.14-color-operations-0.3.0-dist \
  /nix/store/ivdvqdziahxjf69vxl92jahkk905qvmy-python3.13-colormath-3.0.0-dist \
  /nix/store/ya8dpnc7n8rwdmkxzlb0kw53b2gwb43x-python3.14-colormath-3.0.0 \
  /nix/store/n8c48xyr3f38z6qx16l6ci2n05ag0yjr-python3.13-color-operations-0.3.0-dist \
  /nix/store/17npv1di3bphiyp5597n5jmfzpa6996j-python3.14-color-operations-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm0f4pafn4p5211v8i92is0k47ymijas-python3.13-color-operations-0.3.0-dist \
  /nix/store/ik6nj170ndb4wzjhacdlnb7n72ph19mw-python3.13-rio-tiler-9.4.7-dist \
  /nix/store/4997pran001241pnk9g35mp1zmr4x6f3-python3.14-color-operations-0.3.0-dist \
  /nix/store/mq9dza3iqpk56ph79m9hqajr0zvm8z6f-python3.14-rio-tiler-9.4.7-dist \
  /nix/store/0c0h6vh0g6ldfhxgm67j6k1icfrdhq2p-python3.14-rio-tiler-9.4.7 \
  /nix/store/115ab5aq6xqswvbrd1pgm5q31rxw18ds-python3.14-colormath-3.0.0 \
  /nix/store/36bi2qyqa0y4my9ngbhq3ad0sj7syzv7-python3.13-color-operations-0.3.0 \
  /nix/store/agmndawqz4dadygn8gf1g4a69hzrrqbq-python3.13-rio-tiler-9.4.7 \
  /nix/store/b6r6l42v4hi9m80apbbsqksg23hvx8z5-python3.13-colormath-3.0.0 \
  /nix/store/j69pxx7xh0ycgl660i8nifhnpkx0kkhx-python3.14-color-operations-0.3.0 \
  /nix/store/ljp8mqzqfkshlaw79q52fhr12z9hkld0-python3.14-colormath-3.0.0-dist \
  /nix/store/n9h0j7hdalll1jvv2b5wx0rmrkh3g1xl-python3.13-colormath-3.0.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.dmt-core
- python313Packages.dmt-core

  :white_check_mark: 6 packages built:

- python313Packages.color-operations
- python313Packages.colormath
- python314Packages.color-operations
- python314Packages.colormath
- python313Packages.rio-tiler
- python314Packages.rio-tiler

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.dmt-core
- python313Packages.dmt-core
- python313Packages.rio-tiler
- python314Packages.rio-tiler

  :white_check_mark: 4 packages built:

- python313Packages.color-operations
- python313Packages.colormath
- python314Packages.color-operations
- python314Packages.colormath

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.dmt-core
- python314Packages.dmt-core

  :white_check_mark: 6 packages built:

- python313Packages.color-operations
- python313Packages.colormath
- python313Packages.rio-tiler
- python314Packages.color-operations
- python314Packages.colormath
- python314Packages.rio-tiler
