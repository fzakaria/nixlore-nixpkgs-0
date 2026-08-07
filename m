From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.23.0 -> 2.25.0
Date: Fri, 07 Aug 2026 21:57:33 +0000
Message-ID: <550319.c5222405751@nixpkgs.nixlore.dev>
In-Reply-To: <550319@nixpkgs.nixlore.dev>
References: <550319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550319#issuecomment-5222405751
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#550319](https://github.com/NixOS/nixpkgs/pull/550319)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550319`
Commit: [`804bb02493f5f3253dade9c041a2a6c1fc0cab5b`](https://github.com/NixOS/nixpkgs/commit/804bb02493f5f3253dade9c041a2a6c1fc0cab5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/804bb02493f5f3253dade9c041a2a6c1fc0cab5b..pull/550319/head))
Merge: [`b35b2b7cf06725e9f448c5351909d10ea46457da`](https://github.com/NixOS/nixpkgs/commit/b35b2b7cf06725e9f448c5351909d10ea46457da)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31221431404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/n6f4nbs8rsrb49sh3ryqv7dkby9xqal1-zennotes-desktop-2.25.0 \
  /nix/store/zpb668r3xv03kwqd5q871q4idvfrfr3g-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/ahk2ry7dzqhvvdb2fgkzdlm7rwc2992r-config-nix-unit \
  /nix/store/8jb9al2c22nzv492fsx9pc0r06qpgli0-zennotes-desktop-2.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/lir2z9vsj7vz5n45z54kx15yc24vxihz-config-nix-unit \
  /nix/store/k3msqqs1i6qm57q1ycvl6ksw0walvwgl-zennotes-desktop-2.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- zennotes-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- zennotes-desktop
