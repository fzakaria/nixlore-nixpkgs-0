From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ncdu: 2.9.1 -> 2.9.2
Date: Sun, 26 Oct 2025 19:01:58 +0000
Message-ID: <455972.c3448807195@nixpkgs.nixlore.dev>
In-Reply-To: <455972@nixpkgs.nixlore.dev>
References: <455972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455972#issuecomment-3448807195
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455972`
Commit: [`6ed429afb0c2b0611f8615726140136b2f809e0e`](https://github.com/NixOS/nixpkgs/commit/6ed429afb0c2b0611f8615726140136b2f809e0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ed429afb0c2b0611f8615726140136b2f809e0e..pull/455972/head))
Merge: [`56163b8a1d2af651ea7e59c2bf5f1de1da741547`](https://github.com/NixOS/nixpkgs/commit/56163b8a1d2af651ea7e59c2bf5f1de1da741547)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18822257483

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aqqw69j24094db93i3y45b349cwvy66a-ncdu-2.9.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bz1qhr04kf917vhxy9vq9zws8df6ln46-ncdu-2.9.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455972-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hxrkk9jabkhxm2z18jh8ik6qjj3c18jc-ncdu-2.9.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hdsmq6hw430x5mccgx0i18gzb5p5pbbn-ncdu-2.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
