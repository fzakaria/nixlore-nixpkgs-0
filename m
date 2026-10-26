From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tools: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 21:37:29 +0000
Message-ID: <579287.c6427939380@nixpkgs.nixlore.dev>
In-Reply-To: <579287@nixpkgs.nixlore.dev>
References: <579287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579287#issuecomment-6427939380
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 579287`
Commit: [`7e5364e5a6dd69707bd8f9ff08c68b7a46f32fce`](https://github.com/NixOS/nixpkgs/commit/7e5364e5a6dd69707bd8f9ff08c68b7a46f32fce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e5364e5a6dd69707bd8f9ff08c68b7a46f32fce..pull/579287/head))
Merge: [`019bd7c9c7b4785ac03edfd21d5b0ca111164986`](https://github.com/NixOS/nixpkgs/commit/019bd7c9c7b4785ac03edfd21d5b0ca111164986)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40405321765/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/xcn4b3dxg2gj7flxardpn2583qnr40vv-ssh-tools-1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/msh1h0437h3m5y9wfrz8hzb3i4xcskm2-ssh-tools-1.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/z2rry2r2waxld22vg3652p2za0jgrm48-ssh-tools-1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssh-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssh-tools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ssh-tools
