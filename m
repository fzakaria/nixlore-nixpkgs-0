From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.64.0 -> 0.65.0
Date: Wed, 24 Sep 2025 06:00:58 +0000
Message-ID: <445711.c3326660655@nixpkgs.nixlore.dev>
In-Reply-To: <445711@nixpkgs.nixlore.dev>
References: <445711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445711#issuecomment-3326660655
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445711`
Commit: [`aa280fd4f9fe090bc2ef2cc9a1430ec7f8a26644`](https://github.com/NixOS/nixpkgs/commit/aa280fd4f9fe090bc2ef2cc9a1430ec7f8a26644) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa280fd4f9fe090bc2ef2cc9a1430ec7f8a26644..pull/445711/head))
Merge: [`235e8d41f0cdafe3d01d0da5b72df7c8293d4d14`](https://github.com/NixOS/nixpkgs/commit/235e8d41f0cdafe3d01d0da5b72df7c8293d4d14)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17967396631

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445711-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d43g9gwiwl6z8pl5kvkaa275175bn4g5-difftastic-0.65.0 \
  /nix/store/22n49lpfmwdbmygad2gp1pl8i3p8ywp4-nix-unit-2.30.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445711-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z862h6ly9w8gn6lhm1cijmz5cf54g3ig-difftastic-0.65.0 \
  /nix/store/s51ql6vfhh5y4xw2vpjzr5hawmk642wx-nix-unit-2.30.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445711-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rmkrb06p0nhjg2y4bn5abnzw58jbzbg8-difftastic-0.65.0 \
  /nix/store/5sx5nbwv4lgkks8z2s04v98a4ys86vmj-nix-unit-2.30.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445711-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3w9gxcw0a2zz0x2is3dscapm4932kr6-difftastic-0.65.0 \
  /nix/store/bx34gcd2m6v1fyajqrv5ivi86n8z2n7r-nix-unit-2.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- difftastic
- nix-unit
