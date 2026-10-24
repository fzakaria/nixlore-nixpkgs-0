From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzls: init
Date: Sat, 24 Oct 2026 19:26:27 +0000
Message-ID: <578341.c6388531816@nixpkgs.nixlore.dev>
In-Reply-To: <578341@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341#issuecomment-6388531816
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 578341 --tests`
Commit: [`32b62f015330d8e62bf062cb12845a7c941e7a3c`](https://github.com/NixOS/nixpkgs/commit/32b62f015330d8e62bf062cb12845a7c941e7a3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32b62f015330d8e62bf062cb12845a7c941e7a3c..pull/578341/head))
Merge: [`790afcc53fbcdf6a11ff46491c7c51d88610edb4`](https://github.com/NixOS/nixpkgs/commit/790afcc53fbcdf6a11ff46491c7c51d88610edb4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40123435408/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q9pmj0ha39njiila707dwp0xgalzw51w-anyzig-2026_10_23 \
  /nix/store/r1483npm3gcs2h30pysg41j9k4141mp8-anyzls-2026_10_23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/256pir65q282ipqa62svhf7432x1jmhd-anyzls-2026_10_23 \
  /nix/store/gpj8i8p8n18bkk3w2p6x3xhpqamk20hx-anyzig-2026_10_23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lp5z0zwa340nr6mi2f6fll8vmnxy5246-anyzls-2026_10_23 \
  /nix/store/96314z7bgpfhhj1w8r95ry0493kvlvf0-anyzig-2026_10_23
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anyzig
- anyzls
