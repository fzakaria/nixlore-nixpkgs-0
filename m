From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senv: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 21:37:02 +0000
Message-ID: <579288.c6427931053@nixpkgs.nixlore.dev>
In-Reply-To: <579288@nixpkgs.nixlore.dev>
References: <579288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579288#issuecomment-6427931053
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 579288`
Commit: [`ce0f0814553a1f887e57e1a8724d5748394f0e9a`](https://github.com/NixOS/nixpkgs/commit/ce0f0814553a1f887e57e1a8724d5748394f0e9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce0f0814553a1f887e57e1a8724d5748394f0e9a..pull/579288/head))
Merge: [`a7f0a52172f0383c1cd37482b1b5bc3238f49550`](https://github.com/NixOS/nixpkgs/commit/a7f0a52172f0383c1cd37482b1b5bc3238f49550)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40405340399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/k307ai8sywsqndqshnyp8n80f0kgclhh-senv-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zyj7pk3z4kk7nng0mr96l98cb53zg48x-senv-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/8bmb9n15kkn7lkla0zp74d3avlk3z91p-senv-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- senv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- senv

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- senv
