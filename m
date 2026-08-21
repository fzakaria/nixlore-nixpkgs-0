From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: 0.14.0 -> 0.15.7
Date: Fri, 21 Aug 2026 13:12:20 +0000
Message-ID: <549694.c5370221562@nixpkgs.nixlore.dev>
In-Reply-To: <549694@nixpkgs.nixlore.dev>
References: <549694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549694#issuecomment-5370221562
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#549694](https://github.com/NixOS/nixpkgs/pull/549694)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 549694`
Commit: [`bdfb7f7b57720107772e39618e92d78b0f962d49`](https://github.com/NixOS/nixpkgs/commit/bdfb7f7b57720107772e39618e92d78b0f962d49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdfb7f7b57720107772e39618e92d78b0f962d49..pull/549694/head))
Merge: [`1e38778659535789bbfa54e27e72ff9588fa79d5`](https://github.com/NixOS/nixpkgs/commit/1e38778659535789bbfa54e27e72ff9588fa79d5)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32484300502/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/9akmw1rscva97q9vclvj405855kmfx0k-dwarfs-0.15.7 \
  /nix/store/hnipa38aaggnwkg1ldzdfzq91wd48i46-gearlever-3.4.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/qkwpwgqab6dy5bp06fyhyz6x4yzbk4yb-gearlever-3.4.7 \
  /nix/store/c0ncn7x7sirhh93ybaz39xm68b2c609r-dwarfs-0.15.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever
