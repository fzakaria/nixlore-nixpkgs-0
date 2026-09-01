From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: fix icon lookup
Date: Tue, 01 Sep 2026 22:57:07 +0000
Message-ID: <558386.c5501541750@nixpkgs.nixlore.dev>
In-Reply-To: <558386@nixpkgs.nixlore.dev>
References: <558386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558386#issuecomment-5501541750
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558386`
Commit: [`5e89b200f9ee660abaab1097b7d7f194edd69c45`](https://github.com/NixOS/nixpkgs/commit/5e89b200f9ee660abaab1097b7d7f194edd69c45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e89b200f9ee660abaab1097b7d7f194edd69c45..pull/558386/head))
Merge: [`9afcd28ea237295255312140efb8346836377110`](https://github.com/NixOS/nixpkgs/commit/9afcd28ea237295255312140efb8346836377110)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/33568332167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1dcx4ddm9chll3gzqax8agbbl9vvl2wc-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4a66vzgyc9qns8lf8as14hmmvnkvmcnm-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ai9as2fnv0kfzsjgbb255yr1m4zbxs69-ninjabrain-bot-1.5.2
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ninjabrain-bot
