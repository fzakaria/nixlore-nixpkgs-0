From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzig: init at 2026_03_26
Date: Wed, 09 Sep 2026 16:02:28 +0000
Message-ID: <561640.c5604882308@nixpkgs.nixlore.dev>
In-Reply-To: <561640@nixpkgs.nixlore.dev>
References: <561640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561640#issuecomment-5604882308
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 561640`
Commit: [`4d0427a24276b04cd42b2ad3db512434a84cb935`](https://github.com/NixOS/nixpkgs/commit/4d0427a24276b04cd42b2ad3db512434a84cb935) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d0427a24276b04cd42b2ad3db512434a84cb935..pull/561640/head))
Merge: [`e2c614fd36b5a711a6061c7b195f19752464fa18`](https://github.com/NixOS/nixpkgs/commit/e2c614fd36b5a711a6061c7b195f19752464fa18)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34373218023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s601dwkdipjkf23mzg8mf5hg6sd0xn0s-anyzig-2026_03_26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g4vwhld3n8viixs3r18aqcrxvninnsr0-anyzig-2026_03_26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f34icrczjaf9c8g768730pssam1qn2bs-anyzig-2026_03_26
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anyzig
