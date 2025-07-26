From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] anubis: 1.21.0 -> 1.21.3
Date: Sat, 26 Jul 2025 00:31:49 +0000
Message-ID: <428478.c3120793595@nixpkgs.nixlore.dev>
In-Reply-To: <428478@nixpkgs.nixlore.dev>
References: <428478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428478#issuecomment-3120793595
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428478`
Commit: [`f5f939ce44a07ec8dfe14fa5c8ee9c69ad503bd6`](https://github.com/NixOS/nixpkgs/commit/f5f939ce44a07ec8dfe14fa5c8ee9c69ad503bd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5f939ce44a07ec8dfe14fa5c8ee9c69ad503bd6..pull/428478/head))
Merge: [`a7300fedb7c6b274dadff557d44f0d2b90080043`](https://github.com/NixOS/nixpkgs/commit/a7300fedb7c6b274dadff557d44f0d2b90080043)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16533957005

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vhg7yl3mjzxhx6kmdk5xwdk3mw7z59bv-anubis-1.21.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428478-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r16yl91f9w8ibz9qp7cwhip1n0bdff9v-anubis-1.21.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iikyfw56ily3k29wdm7vhviklsxfh8vf-anubis-1.21.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
