From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Sat, 16 May 2026 13:27:26 +0000
Message-ID: <519749.c4466990736@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4466990736
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519749`
Commit: [`64561fae534a8116cd403f11eb5390a34375d5cd`](https://github.com/NixOS/nixpkgs/commit/64561fae534a8116cd403f11eb5390a34375d5cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64561fae534a8116cd403f11eb5390a34375d5cd..pull/519749/head))
Merge: [`e4f875efbd2ee7b55686ab14c173bb9fc757c85e`](https://github.com/NixOS/nixpkgs/commit/e4f875efbd2ee7b55686ab14c173bb9fc757c85e)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/25962801520

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519749-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/0ypz0j24mxrj3kpax1vzw3wsv8mxwz80-pocket-id-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519749-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/dp8vyjm9ij24m0qbkbv5qhyqqm3p8f02-pocket-id-1.16.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519749-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/idwc7l5vh3kfg9wr9rl3c1vdaxw4p7xj-pocket-id-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pocket-id
