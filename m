From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.17.0 -> 0.18.0, enable structuredAttrs
Date: Mon, 09 Nov 2026 11:58:42 +0000
Message-ID: <585401.c6739490759@nixpkgs.nixlore.dev>
In-Reply-To: <585401@nixpkgs.nixlore.dev>
References: <585401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585401#issuecomment-6739490759
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 585401 --tests`
Commit: [`a843c275cd585c0bb16b0b80989e469d336fe1a0`](https://github.com/NixOS/nixpkgs/commit/a843c275cd585c0bb16b0b80989e469d336fe1a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a843c275cd585c0bb16b0b80989e469d336fe1a0..pull/585401/head))
Merge: [`1abb33f0b25b02d3ca930a794ef82d7709f6cc71`](https://github.com/NixOS/nixpkgs/commit/1abb33f0b25b02d3ca930a794ef82d7709f6cc71)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42609875781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7kjwgc714x27jrzsjjwn3s707l1y5830-radicle-desktop-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vvlrfrs7xb5mjhr55i4zrzb2cv5j7f7m-radicle-desktop-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6fqlkgd6lkcc41dpkv2zmc03ccgqvisr-radicle-desktop-0.18.0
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
