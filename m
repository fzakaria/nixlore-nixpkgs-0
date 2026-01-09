From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] radicle-httpd: 0.20.0 -> 0.22.0, modernize, adopt
Date: Fri, 09 Jan 2026 10:36:14 +0000
Message-ID: <478349.c3728344477@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349#issuecomment-3728344477
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478349 -a radicle-httpd.test`
Commit: [`9a84af4dce84cd5a0b15a58d15f2af950f811a84`](https://github.com/NixOS/nixpkgs/commit/9a84af4dce84cd5a0b15a58d15f2af950f811a84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a84af4dce84cd5a0b15a58d15f2af950f811a84..pull/478349/head))
Merge: [`c92cb27bf4e385b61e06b3cafdee8d115bcfe99c`](https://github.com/NixOS/nixpkgs/commit/c92cb27bf4e385b61e06b3cafdee8d115bcfe99c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20848446386

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478349-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l1js2143xbzsg2w033pjp6h476w2hlxb-radicle-explorer-0.22.0 \
  /nix/store/9bkkmyba16mwkv2m3zbrl37qbx5cyi67-radicle-httpd-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478349-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/18wynr6cg92sa5dmzhvv666ahcwhzym1-radicle-explorer-0.22.0 \
  /nix/store/g4svfakls95y2gi74h13rc06k7ivv0n1-radicle-httpd-0.22.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478349-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/37iwpwygc9ikr24fqg4z973yb38a12z2-radicle-explorer-0.22.0 \
  /nix/store/wxqn56zz6z07kwrdsky16bl0sglh4q8f-radicle-httpd-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478349-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/69f5p6fq1r8sc8qg0mxbvqgnrh2d36z4-radicle-explorer-0.22.0 \
  /nix/store/qm648lsqkcl2chpbcnaq13pnwd5ssv5z-radicle-httpd-0.22.0
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- radicle-httpd.test

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- radicle-httpd.test

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- radicle-httpd.test

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- radicle-httpd.test

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
