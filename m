From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-desktop: 0.13.0 -> 0.14.0
Date: Mon, 27 Jul 2026 22:04:40 +0000
Message-ID: <546430.c5097307982@nixpkgs.nixlore.dev>
In-Reply-To: <546430@nixpkgs.nixlore.dev>
References: <546430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546430#issuecomment-5097307982
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`58cdf53`](https://github.com/Defelo/nixpkgs-review-gha/commit/58cdf530b1149b3d878390009438cfb391f89d00))

Command: `nixpkgs-review pr 546430`
Commit: [`6e5b8ba361f938f858fbeb48d6636fe80a014547`](https://github.com/NixOS/nixpkgs/commit/6e5b8ba361f938f858fbeb48d6636fe80a014547) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e5b8ba361f938f858fbeb48d6636fe80a014547..pull/546430/head))
Merge: [`df8741b400dca509aab6eb3c920bac8b47a696d5`](https://github.com/NixOS/nixpkgs/commit/df8741b400dca509aab6eb3c920bac8b47a696d5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30307530336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/snrlhw56fcjkhjy05612dc23apxmw4yq-radicle-desktop-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bgn14f03lb4ymmd0z9zjgbjjrazn13ja-radicle-desktop-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b1pxjn144q5qfn915ywnk5sg2l7w18rb-radicle-desktop-0.14.0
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-desktop
