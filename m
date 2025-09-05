From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] radicle-desktop: init at 0.8.0
Date: Fri, 05 Sep 2025 16:17:41 +0000
Message-ID: <440402.c3258931459@nixpkgs.nixlore.dev>
In-Reply-To: <440402@nixpkgs.nixlore.dev>
References: <440402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440402#issuecomment-3258931459
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440402`
Commit: [`80302a496ae7732863a1143ffcc5833a26ead6c5`](https://github.com/NixOS/nixpkgs/commit/80302a496ae7732863a1143ffcc5833a26ead6c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80302a496ae7732863a1143ffcc5833a26ead6c5..pull/440402/head))
Merge: [`b7c48d42c23b8cf6aa739301f39b0e0917619efd`](https://github.com/NixOS/nixpkgs/commit/b7c48d42c23b8cf6aa739301f39b0e0917619efd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17497985372

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440402-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vzd4qc3xqxayrz1i3njapz6rrfr6qzvj-radicle-desktop-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440402-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7dmgan8alisn6gf80jzr8h254mm2n9s1-radicle-desktop-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
