From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: fix build on darwin
Date: Mon, 02 Mar 2026 17:34:24 +0000
Message-ID: <495889.c3985855720@nixpkgs.nixlore.dev>
In-Reply-To: <495889@nixpkgs.nixlore.dev>
References: <495889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495889#issuecomment-3985855720
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495889`
Commit: [`e7649c39cf09910bedbb5b861b516f3a41cedaca`](https://github.com/NixOS/nixpkgs/commit/e7649c39cf09910bedbb5b861b516f3a41cedaca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7649c39cf09910bedbb5b861b516f3a41cedaca..pull/495889/head))
Merge: [`f241f6b1be08c5dbe58828710c688791d101ba75`](https://github.com/NixOS/nixpkgs/commit/f241f6b1be08c5dbe58828710c688791d101ba75)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22587222883

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495889-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dp2il9gvj3n71cglvd1sjipmg66s1zqj-radicle-desktop-0.8.0
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-desktop
