From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slipshow: 0.6.0 -> 0.7.0
Date: Mon, 01 Dec 2025 15:24:53 +0000
Message-ID: <466844.c3597170133@nixpkgs.nixlore.dev>
In-Reply-To: <466844@nixpkgs.nixlore.dev>
References: <466844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466844#issuecomment-3597170133
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466844`
Commit: [`f4fe3e50807bb130d3e9417d91ca4584a4c32c25`](https://github.com/NixOS/nixpkgs/commit/f4fe3e50807bb130d3e9417d91ca4584a4c32c25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4fe3e50807bb130d3e9417d91ca4584a4c32c25..pull/466844/head))
Merge: [`131762555bbfded5aea627ef78ec02d0ea121c81`](https://github.com/NixOS/nixpkgs/commit/131762555bbfded5aea627ef78ec02d0ea121c81)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19827528426

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466844-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hphv5mccvfl3nmwqk8nn1clv6pw418gq-ocaml5.3.0-slipshow-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466844-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vvk7parrzhm2avlf7cg151rd8am4yq41-ocaml5.3.0-slipshow-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466844-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/912vldflwg7ddka2nvl4nk0v4wqar9pj-ocaml5.3.0-slipshow-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466844-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hiqi4ni3wavwx0iv2m6f39rrci4412l3-ocaml5.3.0-slipshow-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slipshow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slipshow

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- slipshow

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- slipshow
