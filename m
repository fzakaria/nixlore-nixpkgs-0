From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Thu, 11 Jun 2026 20:00:22 +0000
Message-ID: <530840.c4684453022@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-4684453022
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 530840`
Commit: [`21731d7329c26c271146067cd61bfff38f4ca215`](https://github.com/NixOS/nixpkgs/commit/21731d7329c26c271146067cd61bfff38f4ca215) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21731d7329c26c271146067cd61bfff38f4ca215..pull/530840/head))
Merge: [`726ac22ceb1c1f45c890459297b48649f1f6acb3`](https://github.com/NixOS/nixpkgs/commit/726ac22ceb1c1f45c890459297b48649f1f6acb3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27373090500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i9nqqxkhml8dyww6cc5cazl4w7kfg1qs-chuckya-0-unstable-2026-06-10 \
  /nix/store/plai1x83wndfqlfzz5p8mk32d523fwaj-mastodon-4.5.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/11mk905p2a4mg89rxa4ypdaza3hbpfg6-mastodon-4.5.11 \
  /nix/store/x8n2x7yqpzz4dsa2gkjcns9j8dxc8jfx-chuckya-0-unstable-2026-06-10
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chuckya
- mastodon

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- chuckya
- mastodon

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
