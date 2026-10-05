From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mask: use lua 5.5
Date: Mon, 05 Oct 2026 15:10:05 +0000
Message-ID: <570541.c5997274151@nixpkgs.nixlore.dev>
In-Reply-To: <570541@nixpkgs.nixlore.dev>
References: <570541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570541#issuecomment-5997274151
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0ffc309`](https://github.com/Defelo/nixpkgs-review-gha/commit/0ffc3092b71130e1077f5b58f59770e0326ad2cf))

Command: `nixpkgs-review pr 570541 --tests`
Commit: [`89653a6dc1f6d53a7e106cd4766392b814990488`](https://github.com/NixOS/nixpkgs/commit/89653a6dc1f6d53a7e106cd4766392b814990488) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89653a6dc1f6d53a7e106cd4766392b814990488..pull/570541/head))
Merge: [`7577ec54446d8c0885690ea4e71d91aa69be8ff1`](https://github.com/NixOS/nixpkgs/commit/7577ec54446d8c0885690ea4e71d91aa69be8ff1)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37329555791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b4nsxdx4q6i0cfnvhy2lg261s9h84qsf-mask-0.11.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5j587cgqhbcvjcin827dvxcxrr7h6fc0-mask-0.11.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b6rb7pmafj4wy29n96b2asgh7gbprdl2-mask-0.11.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mask

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mask

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mask
