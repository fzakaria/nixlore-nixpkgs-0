From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.130.0 -> 1.131.0
Date: Fri, 19 Sep 2025 11:33:46 +0000
Message-ID: <444207.c3311851221@nixpkgs.nixlore.dev>
In-Reply-To: <444207@nixpkgs.nixlore.dev>
References: <444207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444207#issuecomment-3311851221
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444207`
Commit: [`bcd36993eb10dca81c45c4825ec395cf90b2c16d`](https://github.com/NixOS/nixpkgs/commit/bcd36993eb10dca81c45c4825ec395cf90b2c16d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcd36993eb10dca81c45c4825ec395cf90b2c16d..pull/444207/head))
Merge: [`ae316e30ca528b8a46d9fcead701200b9319a8bd`](https://github.com/NixOS/nixpkgs/commit/ae316e30ca528b8a46d9fcead701200b9319a8bd)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/17851218060

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444207-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/nbqfibrvd9qb1gihp2m0l07m9av059vr-circt-1.131.0 \
  /nix/store/1x1bnsgdcdx8ndwqfixss7rk5i7x574n-circt-1.131.0-dev \
  /nix/store/f28gmvcr7bn12wshvyk79d0r5h3v8m6b-circt-1.131.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444207-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/61q7khs18giqpad294npy0wvn7b7rw4r-circt-1.131.0 \
  /nix/store/5rw3409ff8igxfhr9gzpvdq6kqs21b8p-circt-1.131.0-dev \
  /nix/store/xfrjalr0399ibwk4p2mdd8ip99nakdck-circt-1.131.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444207-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/qg080kndm40a0nklv3y6xjgk91p9mwyd-circt-1.131.0 \
  /nix/store/h8m88038yaqcfr643l53qb1nwxn6mky7-circt-1.131.0-dev \
  /nix/store/vrknspplw9xq7sd1x8f6i5lnmny2b35l-circt-1.131.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444207-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/bg7q0msbrs7bpj72cswy40bd2g16g65s-circt-1.131.0 \
  /nix/store/crv284axrasxl80gkj5788rrlhj5gis6-circt-1.131.0-dev \
  /nix/store/yg0j6hjj8lij2igysiswmyj0m10dlr7h-circt-1.131.0-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib
