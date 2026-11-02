From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] miniflux: 2.3.4 -> 2.3.5
Date: Mon, 02 Nov 2026 13:52:21 +0000
Message-ID: <582220.c6578882820@nixpkgs.nixlore.dev>
In-Reply-To: <582220@nixpkgs.nixlore.dev>
References: <582220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582220#issuecomment-6578882820
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582220`
Commit: [`8cb1758916dea525be47d833ebe83b67bcbb752a`](https://github.com/NixOS/nixpkgs/commit/8cb1758916dea525be47d833ebe83b67bcbb752a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cb1758916dea525be47d833ebe83b67bcbb752a..pull/582220/head))
Merge: [`72c751a3c66fa91ae83f8939f2ad0f95beac9444`](https://github.com/NixOS/nixpkgs/commit/72c751a3c66fa91ae83f8939f2ad0f95beac9444)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41456128597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/8fdjdgg1rpvh7a4570pxqd410kmp0jhg-miniflux-2.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/85i9v1pmyj2mqnp4rky1bg82igymcxlk-miniflux-2.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/g07kxbmicynp5h2cnkv16zxzvxizwzdn-miniflux-2.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- miniflux
