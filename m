From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.1.6 -> 3.2.0
Date: Fri, 07 Aug 2026 16:06:23 +0000
Message-ID: <547727.c5219340866@nixpkgs.nixlore.dev>
In-Reply-To: <547727@nixpkgs.nixlore.dev>
References: <547727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547727#issuecomment-5219340866
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#547727](https://github.com/NixOS/nixpkgs/pull/547727)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 547727`
Commit: [`eef347dc3bb034bbf7e116a6bfb09c70fe46efa2`](https://github.com/NixOS/nixpkgs/commit/eef347dc3bb034bbf7e116a6bfb09c70fe46efa2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eef347dc3bb034bbf7e116a6bfb09c70fe46efa2..pull/547727/head))
Merge: [`fa30f858ff2314cc9edb80a73e87384e7fd04478`](https://github.com/NixOS/nixpkgs/commit/fa30f858ff2314cc9edb80a73e87384e7fd04478)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31195351776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/7kn8x6wmp0sl31ygl17wxnl6ndn133dz-tuxbox-3.2.0-dist \
  /nix/store/r6cxc938g3d4xnyi1kyvpb6a33w5xrym-tuxbox-3.2.0 \
  /nix/store/mrwy4gs8lv9cm953331hiysa089zl6w8-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/gbhjysf756zr71646mxwra84x3ypj4ix-tuxbox-3.2.0 \
  /nix/store/vbd0rc4xf4aqrzmagh4ym28xm0h0mqgx-config-nix-unit \
  /nix/store/n8r7ngzg5xd339za6sfb9zx1nrd60qm9-tuxbox-3.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/ydxgfpqj24lb5sn46kzl1s62b9424ay6-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tuxbox

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tuxbox

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
