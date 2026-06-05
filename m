From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.1.5 -> 7.2.1
Date: Fri, 05 Jun 2026 22:50:43 +0000
Message-ID: <528616.c4636190290@nixpkgs.nixlore.dev>
In-Reply-To: <528616@nixpkgs.nixlore.dev>
References: <528616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528616#issuecomment-4636190290
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0cfc9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0cfc9e39a9ad4f664c3efbc0151cad22c95a58d))

Command: `nixpkgs-review pr 528616 -a chhoto-url.tests`
Commit: [`4a60eefc1f573a4afc7b3ab31c4c55ba230bda48`](https://github.com/NixOS/nixpkgs/commit/4a60eefc1f573a4afc7b3ab31c4c55ba230bda48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a60eefc1f573a4afc7b3ab31c4c55ba230bda48..pull/528616/head))
Merge: [`3d09a2468d76149f5182d682879fd8311574e019`](https://github.com/NixOS/nixpkgs/commit/3d09a2468d76149f5182d682879fd8311574e019)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27043893766

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2mj8k92k5da25h8dxmbavcqrzj94f5gi-chhoto-url-7.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l2fy2q5ybg5ycyghiqyz8bx2d0lbkbv4-chhoto-url-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yr7rjhryxf55gjsyxwswv182n41b3wig-chhoto-url-7.2.1
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- chhoto-url.tests.chhoto-url
:white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
