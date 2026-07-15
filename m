From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: modernize
Date: Wed, 15 Jul 2026 20:36:04 +0000
Message-ID: <540637.c4985045289@nixpkgs.nixlore.dev>
In-Reply-To: <540637@nixpkgs.nixlore.dev>
References: <540637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540637#issuecomment-4985045289
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 540637`
Commit: [`1caabe30b4216c5ec935e90a73b00bf613b3fe9f`](https://github.com/NixOS/nixpkgs/commit/1caabe30b4216c5ec935e90a73b00bf613b3fe9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1caabe30b4216c5ec935e90a73b00bf613b3fe9f..pull/540637/head))
Merge: [`282d9295f4ca6c7f1d86650c4399c1da9b8217dc`](https://github.com/NixOS/nixpkgs/commit/282d9295f4ca6c7f1d86650c4399c1da9b8217dc)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/29448509091/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r18qw38ldlgv8wdl1vl6wjdwd2bg6i6m-kalamine-0.40-dist \
  /nix/store/fd42b708sw2vfskrfmxkm880bv95096h-kalamine-0.40
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jis614ll80bz57fnmcndncsv5wryp8iw-kalamine-0.40-dist \
  /nix/store/xp1kmbfpx5xc70cx8wla0ic9dirmiw83-kalamine-0.40
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dwzbbrqcqm6viwxjfn1c2xdh5d217rdf-kalamine-0.40-dist \
  /nix/store/349fa202rh000w5lc6h14nx1f8lmagq9-kalamine-0.40
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kalamine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kalamine

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kalamine
