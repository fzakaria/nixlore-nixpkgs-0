From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Wed, 13 May 2026 16:13:02 +0000
Message-ID: <519824.c4443028011@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4443028011
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519824`
Commit: [`f002d602089973d1959f449c00eb6c35ba9e8176`](https://github.com/NixOS/nixpkgs/commit/f002d602089973d1959f449c00eb6c35ba9e8176) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f002d602089973d1959f449c00eb6c35ba9e8176..pull/519824/head))
Merge: [`728b70e12eb704400dae17ca9484064754685994`](https://github.com/NixOS/nixpkgs/commit/728b70e12eb704400dae17ca9484064754685994)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25810921791

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519824-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/43x7vih52sr1jacd5yxfg5n5xc8vggln-fastfetch-2.63.1 \
  /nix/store/rgf5048s4imb44n44vkfyjczjrb5v5y9-fastfetch-2.63.1-man \
  /nix/store/pw825rpjvqgrvwsjj96f2kyz7v6nlxln-fastfetch-2.63.1 \
  /nix/store/dixyc9adv14zx60cg2bqh8wk42m075fh-fastfetch-2.63.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519824-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3wp528sgc4cgvnlswx16zymg5jmii1k9-fastfetch-2.63.1 \
  /nix/store/nclv7ncx5vj8v2ag1pbrq2avzia7c1gh-fastfetch-2.63.1-man \
  /nix/store/65x0hfglmdvxs2cczx5vasjgxz4qfig8-fastfetch-2.63.1 \
  /nix/store/qbsg6hp5k08n9dq3h2jhg80l9drfw4gc-fastfetch-2.63.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519824-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d4jl2s92509jaav6lwgnficcn0h4mkx9-fastfetch-2.63.1 \
  /nix/store/spq3rkfnz4b8ilgq9g02dxdb0i1ya2is-fastfetch-2.63.1-man \
  /nix/store/kf385rshgnqxz56mdhpnjmiw2n0c4z28-fastfetch-2.63.1 \
  /nix/store/a08rz86hkv5znwb91sschhydpinp3plk-fastfetch-2.63.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519824-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8cns62xr6xjbf368l5vspfsjdjqnz1c0-fastfetch-2.63.1 \
  /nix/store/vmy97w56pkv6a3ayip7iy3grbzmhb1s9-fastfetch-2.63.1-man \
  /nix/store/qd4piwvanvs8kzqfggnkiwkrpzl4fmhh-fastfetch-2.63.1 \
  /nix/store/130kjxmazlfx405r2bda8f3x0mm29wgd-fastfetch-2.63.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
