From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-vcache: 3.1.1 -> 3.2.0
Date: Sat, 19 Sep 2026 19:24:48 +0000
Message-ID: <565015.c5744685253@nixpkgs.nixlore.dev>
In-Reply-To: <565015@nixpkgs.nixlore.dev>
References: <565015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565015#issuecomment-5744685253
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d82efe8`](https://github.com/Defelo/nixpkgs-review-gha/commit/d82efe87a01d7844431db950d1eb0f2eaa3181d3))

Command: `nixpkgs-review pr 565015 --tests`
Commit: [`6f2a6dd81201b80e2a14d91e1d3d1ee892a4359b`](https://github.com/NixOS/nixpkgs/commit/6f2a6dd81201b80e2a14d91e1d3d1ee892a4359b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f2a6dd81201b80e2a14d91e1d3d1ee892a4359b..pull/565015/head))
Merge: [`b5425b35d5379bb7e9fa90d983a2a692410b798c`](https://github.com/NixOS/nixpkgs/commit/b5425b35d5379bb7e9fa90d983a2a692410b798c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35463776236/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xpdy5mr9vhmhy3bsa2s7pbzbkxx4v5ib-python3.13-django-vcache-3.2.0-dist \
  /nix/store/aj07m1i5mq99llsv5v1amhqgnawca9vi-python3.14-django-vcache-3.2.0-dist \
  /nix/store/pwdqykwmsw82b92k32yp2r56yhckxnfh-python3.13-django-vcache-3.2.0 \
  /nix/store/mykfdrr8illafpmd01h7p4ssxf2xn31x-python3.14-django-vcache-3.2.0 \
  /nix/store/zplqn87kmh0w3gc3sj2m00c0cq6wzyxx-glitchtip-6.2.6
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- glitchtip.tests.glitchtip
:white_check_mark: 3 packages built:

- python313Packages.django-vcache
- python314Packages.django-vcache
- glitchtip
