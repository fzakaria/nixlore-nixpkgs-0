From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nrgkick-api: init at 1.3.1
Date: Fri, 02 Jan 2026 15:43:45 +0000
Message-ID: <476060.c3705614711@nixpkgs.nixlore.dev>
In-Reply-To: <476060@nixpkgs.nixlore.dev>
References: <476060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476060#issuecomment-3705614711
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476060`
Commit: [`7c087ae523c3e0bb73ca978ada8a0fe290e106d8`](https://github.com/NixOS/nixpkgs/commit/7c087ae523c3e0bb73ca978ada8a0fe290e106d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c087ae523c3e0bb73ca978ada8a0fe290e106d8..pull/476060/head))
Merge: [`0c946e0a4766c16383db9a12f147f3d6f2a2b1f7`](https://github.com/NixOS/nixpkgs/commit/0c946e0a4766c16383db9a12f147f3d6f2a2b1f7)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20660967681

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476060-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s46fpcqqa2cw8lz49x2ybqv9h9mqksqi-python3.13-nrgkick-api-1.3.1 \
  /nix/store/f0v803khm6g2k1r4jw4vraqilcw2ld5v-python3.13-nrgkick-api-1.3.1-dist \
  /nix/store/i5cc661zrm73kc4dnr9kpz8cc5rw7qmj-python3.14-nrgkick-api-1.3.1 \
  /nix/store/7i33lwlz2f7vfr26llz5qlqfxspgz28a-python3.14-nrgkick-api-1.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476060-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m0alkqjpcvls3f3dicdqbcvixpbinmq6-python3.13-nrgkick-api-1.3.1 \
  /nix/store/y3cnj2yvmz2pjh4yybg8dvnj00yyd19n-python3.13-nrgkick-api-1.3.1-dist \
  /nix/store/vdnpiz0w4chk8bpcjmcx0714qdfc47v3-python3.14-nrgkick-api-1.3.1 \
  /nix/store/h0wpf31gy272rldz5cb8v7q1c0b3d865-python3.14-nrgkick-api-1.3.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476060-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dnp4mc36b5wz50a3qm7slpqrix738z1l-python3.13-nrgkick-api-1.3.1 \
  /nix/store/9sivbhvcxsy42drx5dv92jxprdi59h07-python3.13-nrgkick-api-1.3.1-dist \
  /nix/store/6v6f9kg612r6zvwg8vadz7nh78jn8jca-python3.14-nrgkick-api-1.3.1 \
  /nix/store/m9gi4hza3l3z82rhzbd09jlfklz4ch3v-python3.14-nrgkick-api-1.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476060-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ka982v2dd7i77fl5kq3zg9qwwsgqwfhk-python3.13-nrgkick-api-1.3.1 \
  /nix/store/q9kw5mizfgd0150r2xrji7l61ac93y95-python3.13-nrgkick-api-1.3.1-dist \
  /nix/store/h611z3ci7jw0673d4mgziddqpab7ia2n-python3.14-nrgkick-api-1.3.1 \
  /nix/store/ivzqm8hbbhn2y5bzkl5ynm73sqbfk2v2-python3.14-nrgkick-api-1.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nrgkick-api
- python313Packages.nrgkick-api.dist
- python314Packages.nrgkick-api
- python314Packages.nrgkick-api.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nrgkick-api
- python313Packages.nrgkick-api.dist
- python314Packages.nrgkick-api
- python314Packages.nrgkick-api.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.nrgkick-api
- python313Packages.nrgkick-api.dist
- python314Packages.nrgkick-api
- python314Packages.nrgkick-api.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.nrgkick-api
- python313Packages.nrgkick-api.dist
- python314Packages.nrgkick-api
- python314Packages.nrgkick-api.dist
