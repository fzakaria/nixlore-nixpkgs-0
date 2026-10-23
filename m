From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-artifact: 0.23.1 -> 0.23.3
Date: Fri, 23 Oct 2026 14:44:17 +0000
Message-ID: <577897.c6367563696@nixpkgs.nixlore.dev>
In-Reply-To: <577897@nixpkgs.nixlore.dev>
References: <577897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577897#issuecomment-6367563696
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577897 --tests`
Commit: [`4195b229cc3efb57dcd5d1bd4644165946a1ba38`](https://github.com/NixOS/nixpkgs/commit/4195b229cc3efb57dcd5d1bd4644165946a1ba38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4195b229cc3efb57dcd5d1bd4644165946a1ba38..pull/577897/head))
Merge: [`eb01dec2a9bd6420897f22a24bfe008f1c95b007`](https://github.com/NixOS/nixpkgs/commit/eb01dec2a9bd6420897f22a24bfe008f1c95b007)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39970086846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jcqw3zjdnip6hakaacy6v2dfgm97nqwh-radicle-artifact-0.23.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/89a1hq35gzj6x7h5gc5774mzpi650bnx-radicle-artifact-0.23.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dqlr6bbxhlm8yfv081yfkk8bakv45rv7-radicle-artifact-0.23.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
