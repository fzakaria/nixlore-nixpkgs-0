From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: fix build with GCC 16
Date: Tue, 06 Oct 2026 10:14:38 +0000
Message-ID: <570002.c6014106872@nixpkgs.nixlore.dev>
In-Reply-To: <570002@nixpkgs.nixlore.dev>
References: <570002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570002#issuecomment-6014106872
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570002`
Commit: [`71f6371a79b1406269c73d2eea2bd39fd92c3bd8`](https://github.com/NixOS/nixpkgs/commit/71f6371a79b1406269c73d2eea2bd39fd92c3bd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71f6371a79b1406269c73d2eea2bd39fd92c3bd8..pull/570002/head))
Merge: [`a4188e316b53556a67f827f39a3b1cf81ffe0928`](https://github.com/NixOS/nixpkgs/commit/a4188e316b53556a67f827f39a3b1cf81ffe0928)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/37446096656/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/8n5p4400cl5jr06cpzm5xxy1y0ckr4h7-grass-8.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/hkv0q35v2fpd13451ifmgf13sz506v3w-grass-8.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zsjfclqsic9m7anryxsbaw7wqi7y9rvh-grass-8.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grass

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- grass
