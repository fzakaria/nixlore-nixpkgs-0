From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: build with -fno-strict-aliasing
Date: Wed, 30 Sep 2026 08:21:01 +0000
Message-ID: <568226.c5907173822@nixpkgs.nixlore.dev>
In-Reply-To: <568226@nixpkgs.nixlore.dev>
References: <568226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568226#issuecomment-5907173822
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`139e4f4`](https://github.com/Defelo/nixpkgs-review-gha/commit/139e4f486626410a9651e9ad8cff877f4b5515b8))

Command: `nixpkgs-review pr 568226 --tests`
Commit: [`1ad1b5a7d6e8a9289fc4a2d9c576e261da8a4c30`](https://github.com/NixOS/nixpkgs/commit/1ad1b5a7d6e8a9289fc4a2d9c576e261da8a4c30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad1b5a7d6e8a9289fc4a2d9c576e261da8a4c30..pull/568226/head))
Merge: [`35415eea9efa08ccc253cdeb86b0816c60141d36`](https://github.com/NixOS/nixpkgs/commit/35415eea9efa08ccc253cdeb86b0816c60141d36)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36688139671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m1wdvpwylqdcj7yk5bwh63pk9nazq1jd-mergiraf-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g6apdk7q250q0bvqpnjvjq39ll23pzg1-mergiraf-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z77wb2nwnch24cj1hm1ss9xfyqnxh9b6-mergiraf-0.19.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mergiraf
