From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofu: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 21:37:41 +0000
Message-ID: <579285.c6427943152@nixpkgs.nixlore.dev>
In-Reply-To: <579285@nixpkgs.nixlore.dev>
References: <579285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579285#issuecomment-6427943152
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 579285`
Commit: [`bf3afdeaf0311118d4533f12c41b28f7fec1dd93`](https://github.com/NixOS/nixpkgs/commit/bf3afdeaf0311118d4533f12c41b28f7fec1dd93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf3afdeaf0311118d4533f12c41b28f7fec1dd93..pull/579285/head))
Merge: [`605065a38cf8dea650fdec94cd1fa1c1c9a7e730`](https://github.com/NixOS/nixpkgs/commit/605065a38cf8dea650fdec94cd1fa1c1c9a7e730)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40405374255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/l29868ckj8bba777xzwahdldhmb6nzba-gofu-2026.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/mx5affp4ycywnbvg7ny4sihnk5mgp602-gofu-2026.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/drkpdhw3295j646n4qjnjkjldjyagikg-gofu-2026.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gofu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gofu

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gofu
