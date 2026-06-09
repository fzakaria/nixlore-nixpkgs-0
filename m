From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] offlineimap: 8.0.2 -> 8.0.3
Date: Tue, 09 Jun 2026 16:46:33 +0000
Message-ID: <529957.c4661956952@nixpkgs.nixlore.dev>
In-Reply-To: <529957@nixpkgs.nixlore.dev>
References: <529957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529957#issuecomment-4661956952
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d7823dc`](https://github.com/Defelo/nixpkgs-review-gha/commit/d7823dcc99c625457dc7f16d1108e0dfab2525fa))

Command: `nixpkgs-review pr 529957`
Commit: [`6a8429f319cffe8a3abd4488cb128d950f008cf4`](https://github.com/NixOS/nixpkgs/commit/6a8429f319cffe8a3abd4488cb128d950f008cf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a8429f319cffe8a3abd4488cb128d950f008cf4..pull/529957/head))
Merge: [`3eac2ef88809893588631c5febed02f96a0274cf`](https://github.com/NixOS/nixpkgs/commit/3eac2ef88809893588631c5febed02f96a0274cf)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27221334251

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0x7rkwdhx4z4azdkbvygbb0h5f1phzik-offlineimap-8.0.3-dist \
  /nix/store/n0sx464s9i45s2vhzkd6nggx6dh6icfc-offlineimap-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b2a8rlbvaizw4rc3b85r1rhmddq27z52-offlineimap-8.0.3-dist \
  /nix/store/2kpiyz1zv5k658dg6y9z21yf25i42gv3-offlineimap-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g3b7nc97pwcl7vgq41sdlmhgxrlrw93v-offlineimap-8.0.3 \
  /nix/store/g9gsynpqpppnkns25145vbr0k4bzyvaw-offlineimap-8.0.3-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- offlineimap

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- offlineimap

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- offlineimap
