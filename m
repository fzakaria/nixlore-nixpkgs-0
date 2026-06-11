From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Thu, 11 Jun 2026 20:29:23 +0000
Message-ID: <530840.c4684761220@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-4684761220
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 530840`
Commit: [`6adbb6baafbd477b27aeee3c301ec00582efeae1`](https://github.com/NixOS/nixpkgs/commit/6adbb6baafbd477b27aeee3c301ec00582efeae1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6adbb6baafbd477b27aeee3c301ec00582efeae1..pull/530840/head))
Merge: [`23862a1679abe9d966ee920e978e453bb2694b48`](https://github.com/NixOS/nixpkgs/commit/23862a1679abe9d966ee920e978e453bb2694b48)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27375085820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q5xy4b830hwjx5dgi6pib7s228cik7nq-chuckya-0-unstable-2026-06-10 \
  /nix/store/x41wcis17czbvrbcjqz57n9phq0z0qsl-mastodon-4.5.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j8mdwz85p5n230k2wxifxn0kils9nsfj-mastodon-4.5.11 \
  /nix/store/s9j6sfjdah150f7qx941s2pxz8h22za4-chuckya-0-unstable-2026-06-10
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
