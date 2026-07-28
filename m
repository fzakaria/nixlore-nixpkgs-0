From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: fix mvnHash
Date: Tue, 28 Jul 2026 01:29:33 +0000
Message-ID: <546512.c5098820071@nixpkgs.nixlore.dev>
In-Reply-To: <546512@nixpkgs.nixlore.dev>
References: <546512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546512#issuecomment-5098820071
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546512`
Commit: [`dbd30bed42be9ae99243120193118ad82e22ad69`](https://github.com/NixOS/nixpkgs/commit/dbd30bed42be9ae99243120193118ad82e22ad69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbd30bed42be9ae99243120193118ad82e22ad69..pull/546512/head))
Merge: [`b3b660be72386e694637f49f95969ca5d2dc7743`](https://github.com/NixOS/nixpkgs/commit/b3b660be72386e694637f49f95969ca5d2dc7743)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30320120634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/m5g0zds97zgvslqrzngb5xnzw0sqkfbn-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/wiiq5kf449smqj1k03f2pd51pm2ws16g-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/i7fihjvq73mmshxwrzn31ddrdnbhl66p-ninjabrain-bot-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ninjabrain-bot
