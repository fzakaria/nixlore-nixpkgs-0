From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ketesa: 1.3.0 -> 1.4.0
Date: Fri, 24 Jul 2026 16:49:28 +0000
Message-ID: <545283.c5072237863@nixpkgs.nixlore.dev>
In-Reply-To: <545283@nixpkgs.nixlore.dev>
References: <545283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545283#issuecomment-5072237863
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 545283`
Commit: [`862c34a7008e5315b7e677db3507ba07919b28c1`](https://github.com/NixOS/nixpkgs/commit/862c34a7008e5315b7e677db3507ba07919b28c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/862c34a7008e5315b7e677db3507ba07919b28c1..pull/545283/head))
Merge: [`9253c64d91b9c093a2fc5ed354aa23548b77a992`](https://github.com/NixOS/nixpkgs/commit/9253c64d91b9c093a2fc5ed354aa23548b77a992)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30110190084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k5r4q11za937kvskib0xpbik8dy19azg-ketesa-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zgfj7g4rcyll7908b7aaw3wgwrrcxw76-ketesa-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7213q7mv9r6gjdw86kjpzrwnbyghk741-ketesa-1.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ketesa
