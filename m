From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zls_0_16: 0.16.0 -> 0.16.1
Date: Sun, 18 Oct 2026 20:59:34 +0000
Message-ID: <575748.c6255077372@nixpkgs.nixlore.dev>
In-Reply-To: <575748@nixpkgs.nixlore.dev>
References: <575748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575748#issuecomment-6255077372
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575748 --tests`
Commit: [`3d13164fda3bb1bb958d6114c965b83767b9ae16`](https://github.com/NixOS/nixpkgs/commit/3d13164fda3bb1bb958d6114c965b83767b9ae16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d13164fda3bb1bb958d6114c965b83767b9ae16..pull/575748/head))
Merge: [`e9151e54f69641c1bb7f4e4be6ff15da4c378119`](https://github.com/NixOS/nixpkgs/commit/e9151e54f69641c1bb7f4e4be6ff15da4c378119)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39165247163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/36d751b99z0bzc1ww2qbb0slck9w7n5c-zls-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c10y7s39k8qxpk2bp85mq31jgc8a559c-zls-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9bgd5l5k2p70vizbp69dqsmmc40ksgl6-zls-0.16.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_16)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_16)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zls (zls_0_16)
