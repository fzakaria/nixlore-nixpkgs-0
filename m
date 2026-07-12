From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: enable strictDeps
Date: Sun, 12 Jul 2026 21:19:56 +0000
Message-ID: <540042.c4952816950@nixpkgs.nixlore.dev>
In-Reply-To: <540042@nixpkgs.nixlore.dev>
References: <540042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540042#issuecomment-4952816950
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 540042 --skip-package firefox-devedition`
Commit: [`80f3b8c11343deee1491fbee64fa7ea33485a990`](https://github.com/NixOS/nixpkgs/commit/80f3b8c11343deee1491fbee64fa7ea33485a990) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80f3b8c11343deee1491fbee64fa7ea33485a990..pull/540042/head))
Merge: [`67255b95189688d83539f47aace1aae3fe0029aa`](https://github.com/NixOS/nixpkgs/commit/67255b95189688d83539f47aace1aae3fe0029aa)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29209323592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m7rc421yskbfa36jjdg90blxnmf2m96h-dropbox-cli-2024.04.17-nautilusExtension \
  /nix/store/lsn1xpibc8qakzkyl33ckfhswa22mqqr-caja-dropbox-1.28.0 \
  /nix/store/y0d46nqc61x9gd2alb1mr6flfdiv9f39-dropbox-246.4.3513 \
  /nix/store/clcc0xzmqjpsh8q3nw7pjid1v9rrds8j-sitespeed-io-39.4.2 \
  /nix/store/hvxknadj1lwhr36v6vafa5m7hp8sch9g-python3.14-helium-7.0.2-dist \
  /nix/store/jcgj3pzgz4zfhmy460jk6h3l77pg9faf-eye-witness-20230525.1 \
  /nix/store/77rxsgmlm5rh9ljams41b62lcr974rs4-python3.13-helium-7.0.2 \
  /nix/store/s0shddrk2gx5hw5cwlj4k1bspgabiww3-python3.13-helium-7.0.2-dist \
  /nix/store/0dgrfs0jw9bsh4m4y4zak3ds0i9brcfv-python3.14-helium-7.0.2 \
  /nix/store/6vw789nn58hm06g5a15pxcsc5856n5fs-dropbox-cli-2024.04.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xlx1s3dkk6bkf9dznf4y95qg2vpzw74q-sitespeed-io-39.4.2 \
  /nix/store/jjjb57iyddypxm9879dja4c2h3h596vn-eye-witness-20230525.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hwjg0fs4b69sr6rc3mszm9iv6wiag5qk-eye-witness-20230525.1
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- caja-dropbox
- dropbox
- dropbox-cli
- eyewitness
- python313Packages.helium
- python314Packages.helium
- sitespeed-io

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- eyewitness
- sitespeed-io

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- eyewitness
