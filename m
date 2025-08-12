From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: 0.8.0 -> 0.9.0
Date: Tue, 12 Aug 2025 13:01:54 +0000
Message-ID: <433088.c3179243209@nixpkgs.nixlore.dev>
In-Reply-To: <433088@nixpkgs.nixlore.dev>
References: <433088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433088#issuecomment-3179243209
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433088`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16909560939

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433088-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m91fiimx8k62yf1bsj103i9jvb9znz11-ocaml5.2.1-owi-0.2-unstable-2025-07-23
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433088-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jiv1nj08qfdzmrsi2s51bl9cy93skzc5-ocaml5.2.1-owi-0.2-unstable-2025-07-23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- owi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- owi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
