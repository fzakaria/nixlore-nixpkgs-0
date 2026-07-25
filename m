From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: add patch for CVE-2026-6893
Date: Sat, 25 Jul 2026 09:03:56 +0000
Message-ID: <545539.c5077860061@nixpkgs.nixlore.dev>
In-Reply-To: <545539@nixpkgs.nixlore.dev>
References: <545539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545539#issuecomment-5077860061
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 545539`
Commit: [`96d5326166cb15b8d4cc137df76186e729bc0d95`](https://github.com/NixOS/nixpkgs/commit/96d5326166cb15b8d4cc137df76186e729bc0d95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96d5326166cb15b8d4cc137df76186e729bc0d95..pull/545539/head))
Merge: [`c5a19eed593d2905d31b64936af8f51f78d2a105`](https://github.com/NixOS/nixpkgs/commit/c5a19eed593d2905d31b64936af8f51f78d2a105)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30151915268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5is9kvwa1mwkgslsrwii3qdspdlm8z71-python3.13-blivet-3.13.2-dist \
  /nix/store/cwdvid955bl48dg8j35kkg303kscppif-blivet-gui-2.6.0 \
  /nix/store/cnj9abf6vbqd2s8hyp3wl426rj3lp8nz-blivet-gui-2.6.0-dist \
  /nix/store/ar7j1k92xgq1b6n80agljdnka9fsbaap-dracut-111 \
  /nix/store/ywarywikiwciq666w6qxayi519hqkrp7-python3.13-blivet-3.13.2 \
  /nix/store/8yqrya8b8dx0krsmivg96aq1qh9b98jc-python3.14-blivet-3.13.2 \
  /nix/store/klzxkpxx02sai6jrncy09cqlc3jlyqhn-python3.14-blivet-3.13.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dm05afwbf1ik72mmksvdnj76a08p9qdn-dracut-111
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- blivet-gui
- dracut
- python313Packages.blivet
- python314Packages.blivet

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dracut

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
