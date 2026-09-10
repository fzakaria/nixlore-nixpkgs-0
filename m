From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.4 -> 2.4.1
Date: Thu, 10 Sep 2026 03:29:50 +0000
Message-ID: <561794.c5612245550@nixpkgs.nixlore.dev>
In-Reply-To: <561794@nixpkgs.nixlore.dev>
References: <561794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561794#issuecomment-5612245550
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 561794`
Commit: [`81afd6854020f4132d6dc5a6378cb1c4b6f514b9`](https://github.com/NixOS/nixpkgs/commit/81afd6854020f4132d6dc5a6378cb1c4b6f514b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81afd6854020f4132d6dc5a6378cb1c4b6f514b9..pull/561794/head))
Merge: [`230804ba37de8a9436886bb3ee2c3d482effa72b`](https://github.com/NixOS/nixpkgs/commit/230804ba37de8a9436886bb3ee2c3d482effa72b)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/34433034164/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6zcjlva6j46wz0jx4m5ic8s6a24bwz9g-freerouting-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fczc9pylhf752zcqpmc0h717bppa22v4-freerouting-2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- freerouting
