From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Wed, 17 Jun 2026 23:35:05 +0000
Message-ID: <530840.c4736444112@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-4736444112
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`83c0556`](https://github.com/Defelo/nixpkgs-review-gha/commit/83c0556b160af2e6bf3e739a04d067c9e65f510c))

Command: `nixpkgs-review pr 530840`
Commit: [`57bea05a700606f40e49a411a58a15cdab77094b`](https://github.com/NixOS/nixpkgs/commit/57bea05a700606f40e49a411a58a15cdab77094b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57bea05a700606f40e49a411a58a15cdab77094b..pull/530840/head))
Merge: [`6592e08659aaa5fcd4921f25cb2ee0d2ccc198a7`](https://github.com/NixOS/nixpkgs/commit/6592e08659aaa5fcd4921f25cb2ee0d2ccc198a7)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27726190012/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j0jssvf59rxw384la47m75fh78h7i346-chuckya-0-unstable-2026-06-13 \
  /nix/store/756sl0zvi7a18f768hzvkdbyz10725f3-mastodon-4.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hp01lcdmb5yw7yri7f7af0l6fx668hdd-mastodon-4.6.0 \
  /nix/store/p0vd6qxqki49wypy9zadn119nx910adw-chuckya-0-unstable-2026-06-13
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
