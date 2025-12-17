From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] xh: 0.25.0 -> 0.25.3
Date: Wed, 17 Dec 2025 12:03:53 +0000
Message-ID: <471636.c3665038714@nixpkgs.nixlore.dev>
In-Reply-To: <471636@nixpkgs.nixlore.dev>
References: <471636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471636#issuecomment-3665038714
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471636`
Commit: [`5c719d60db1b2ef57917a825898594f0e3d09311`](https://github.com/NixOS/nixpkgs/commit/5c719d60db1b2ef57917a825898594f0e3d09311) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c719d60db1b2ef57917a825898594f0e3d09311..pull/471636/head))
Merge: [`140d3ac0b59ca7c80ed5826f59e4b670cd9a4c82`](https://github.com/NixOS/nixpkgs/commit/140d3ac0b59ca7c80ed5826f59e4b670cd9a4c82)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20301718507

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471636-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kyfv6jgbz389aw31k621rhjm55znvq0j-xh-0.25.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471636-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y5skmn3f4zn89gp0g95h7nac5ss6j8m4-xh-0.25.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471636-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9p5n75ag570qwncxnwhxqdk2kjw7z5gj-xh-0.25.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471636-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0wjqs4y51cn2bnj3injs3spdhgx81j25-xh-0.25.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xh
