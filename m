From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: 11.0.2 -> 11.0.3
Date: Tue, 20 Oct 2026 08:17:15 +0000
Message-ID: <574060.c6286610696@nixpkgs.nixlore.dev>
In-Reply-To: <574060@nixpkgs.nixlore.dev>
References: <574060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574060#issuecomment-6286610696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574060`
Commit: [`02c30c67827f8a82b94e88eb9261cace2f7142c5`](https://github.com/NixOS/nixpkgs/commit/02c30c67827f8a82b94e88eb9261cace2f7142c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02c30c67827f8a82b94e88eb9261cace2f7142c5..pull/574060/head))
Merge: [`9939733e7bc8083c68e63f0f61386308e4e02b01`](https://github.com/NixOS/nixpkgs/commit/9939733e7bc8083c68e63f0f61386308e4e02b01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39387280279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdjn1pny5hh6k3i0zal49q3k0sn1y1vr-python3.14-parsedmarc-11.0.3 \
  /nix/store/22w5a2ka00vzwhwy50awyr3b4j3vk8b4-python3.14-parsedmarc-11.0.3-dist \
  /nix/store/pcjxrybq0mazc562g1dfc4a3dsh84qqq-python3.14-parsedmarc-11.0.3 \
  /nix/store/2pd87mfihblzg8vw0nqy15c66vh7pim1-python3.14-parsedmarc-11.0.3-dashboard \
  /nix/store/72s54vpp9qnchmpb597xp1cza4pyq0bd-python3.14-parsedmarc-11.0.3-dashboard \
  /nix/store/r27rysvf46hw3ssqpg2wkaqlsvwis2cm-python3.14-parsedmarc-11.0.3-dist \
  /nix/store/crk2c1arghvybqll4xmhbxy7na0c0w1l-python3.13-parsedmarc-11.0.3-dist \
  /nix/store/2k0f73m3v09i84jkw7wb7cqi6sglpi2h-python3.13-parsedmarc-11.0.3-dashboard \
  /nix/store/n1k3c2l53zv6pkm2lmjjlil7wwp5x8ky-python3.13-parsedmarc-11.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3vk629i7lqkwmzdcn0bzxw32pb0fkwn-python3.13-parsedmarc-11.0.3 \
  /nix/store/in6jip6x4c14impdp1mm3sjvamgj906y-python3.13-parsedmarc-11.0.3-dashboard \
  /nix/store/mcl2lnsy309d0gcsily1zkaiqpzqw502-python3.14-parsedmarc-11.0.3-dashboard \
  /nix/store/br508xnnskybx2s2sn3d16036kjh6v96-python3.14-parsedmarc-11.0.3-dashboard \
  /nix/store/ax43r4sn8gxachcr23wcvv5gmhni3q3g-python3.13-parsedmarc-11.0.3-dist \
  /nix/store/jjjbl499y0yzn94nr9q53cjbvybm1190-python3.14-parsedmarc-11.0.3-dist \
  /nix/store/icidqb6c3zvi2c9c8pli6dza7kwvnpqn-python3.14-parsedmarc-11.0.3 \
  /nix/store/cb18vf77nmpmm85r0ayaq2l84y2956cn-python3.14-parsedmarc-11.0.3 \
  /nix/store/wwxgm9p8d6n3kmblmvz127d93kkbfpd6-python3.14-parsedmarc-11.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w86z4dmlkwkj64vj90ncgqnmdws0l16a-python3.14-parsedmarc-11.0.3 \
  /nix/store/w8xkyvygj49sbhrbpbflnpi6kr5lgwdm-python3.13-parsedmarc-11.0.3-dashboard \
  /nix/store/kqqfwls4dy73zqqs9l2rwg7xl3nwkgr7-python3.14-parsedmarc-11.0.3-dist \
  /nix/store/19dcg1l39wn2p7fcmpx1vnqr788hllpy-python3.14-parsedmarc-11.0.3 \
  /nix/store/vya5b6z7yq2sqpxf6yi9g7ha8kp2g3j7-python3.13-parsedmarc-11.0.3-dist \
  /nix/store/fw20136h09xw706sfx7ad6jw11apv47s-python3.14-parsedmarc-11.0.3-dist \
  /nix/store/af4mw7gyqsp106wygqyb5ybypflvspf2-python3.13-parsedmarc-11.0.3 \
  /nix/store/q30ksgry1ya5pdvnqca2g29xiqnhvq48-python3.14-parsedmarc-11.0.3-dashboard \
  /nix/store/4w6pvs7gykn6grnmnqbcfa1hppb4dn59-python3.14-parsedmarc-11.0.3-dashboard
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- parsedmarc
- python314Packages.parsedmarc
- python313Packages.parsedmarc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.parsedmarc
- parsedmarc
- python313Packages.parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- parsedmarc
- python313Packages.parsedmarc
- python314Packages.parsedmarc
