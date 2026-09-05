From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.18.1 -> 0.19.1; uiua-unstable: 0.19.0-rc.1 -> 0.19.1
Date: Sat, 05 Sep 2026 23:01:05 +0000
Message-ID: <560317.c5555371551@nixpkgs.nixlore.dev>
In-Reply-To: <560317@nixpkgs.nixlore.dev>
References: <560317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560317#issuecomment-5555371551
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a1e5b62`](https://github.com/Defelo/nixpkgs-review-gha/commit/a1e5b62a95c39b1ba833852cb3cc9aa25542e7d3))

Command: `nixpkgs-review pr 560317 -a uiua.tests -a uiua-unstable.tests`
Commit: [`a02431e66914672afb101ea283099af8727f44ef`](https://github.com/NixOS/nixpkgs/commit/a02431e66914672afb101ea283099af8727f44ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a02431e66914672afb101ea283099af8727f44ef..pull/560317/head))
Merge: [`9b2d28985bc7cf0acef05151f4b76fdd851be0fe`](https://github.com/NixOS/nixpkgs/commit/9b2d28985bc7cf0acef05151f4b76fdd851be0fe)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33996753583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yx2asq35s8vcckv12nz85anqxgy4m468-uiua-0.19.1 \
  /nix/store/9ca69bhcmz91la2hwcm7cp98sfmkp2h5-uiua386-0.19.1 \
  /nix/store/mlc16j7nc25b00mw5sxkxvgbhmaaqpqw-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pwkyh6h5v5l6nkyfmr0w0nlrladxswhz-uiua-test-run \
  /nix/store/hbj4kf8fxnywgc3z5rifv4y3j82cwynk-uiua-0.19.1 \
  /nix/store/2s5j1bi9vxrgdk4rmz78rh98msh7m6r7-uiua386-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nzd3w7m29q5mdwylp03iqilz024lwhh4-uiua-test-run \
  /nix/store/l3v72r75cwmhp8v0x7vaviaqjx9w9f3a-uiua386-0.19.1 \
  /nix/store/v8w1xlfb11xaggaixql277nmqvniaq0c-uiua-0.19.1
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
