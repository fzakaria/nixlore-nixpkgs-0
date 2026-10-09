From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.16.0 -> 0.17.0
Date: Fri, 09 Oct 2026 12:57:24 +0000
Message-ID: <572102.c6081345821@nixpkgs.nixlore.dev>
In-Reply-To: <572102@nixpkgs.nixlore.dev>
References: <572102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572102#issuecomment-6081345821
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6ae4592`](https://github.com/Defelo/nixpkgs-review-gha/commit/6ae4592e82bded320c4c7e58af9f4fc4511d0cd8))

Command: `nixpkgs-review pr 572102 --tests`
Commit: [`e6311fcda95567b402fca507c6a213e189631843`](https://github.com/NixOS/nixpkgs/commit/e6311fcda95567b402fca507c6a213e189631843) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6311fcda95567b402fca507c6a213e189631843..pull/572102/head))
Merge: [`eccfe9ac66a092f598e331fdcd34d129cd692d62`](https://github.com/NixOS/nixpkgs/commit/eccfe9ac66a092f598e331fdcd34d129cd692d62)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37929661740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3ma73da8g8v8iw2vn2nkf1dxydi30pdy-radicle-desktop-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rnarb2cjydiclahzqk9f1bawfrgakhqn-radicle-desktop-0.17.0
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
:x: 1 package failed to build:

- radicle-desktop
