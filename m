From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdcat: fix build by adding system libs
Date: Thu, 05 Nov 2026 13:49:55 +0000
Message-ID: <583453.c6659660538@nixpkgs.nixlore.dev>
In-Reply-To: <583453@nixpkgs.nixlore.dev>
References: <583453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583453#issuecomment-6659660538
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583453`
Commit: [`41dce2a29e3db72db26fa5a588ac2cd4346e7dc0`](https://github.com/NixOS/nixpkgs/commit/41dce2a29e3db72db26fa5a588ac2cd4346e7dc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41dce2a29e3db72db26fa5a588ac2cd4346e7dc0..pull/583453/head))
Merge: [`6dfb86a82f0e876ce35f74e7c7df8eb80e7805ff`](https://github.com/NixOS/nixpkgs/commit/6dfb86a82f0e876ce35f74e7c7df8eb80e7805ff)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42036040886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ny6vwx3c3rq2jyfd53fljrbab96lswfn-mdcat-2.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vkmib6bp66la8xxxk86k1nz90nn2j6rv-mdcat-2.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/h0xankkh7ayvbk54xk0qz9fxr7l4vxwi-mdcat-2.19.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- lumen

  :white_check_mark: 1 package built:

- mdcat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lumen

  :white_check_mark: 1 package built:

- mdcat

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lumen

  :white_check_mark: 1 package built:

- mdcat
