From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: enable __structuredAttrs
Date: Thu, 20 Aug 2026 04:50:24 +0000
Message-ID: <554569.c5351506889@nixpkgs.nixlore.dev>
In-Reply-To: <554569@nixpkgs.nixlore.dev>
References: <554569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554569#issuecomment-5351506889
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554569`
Commit: [`c128869d49b1a477f3392e2a11dead07a8e1f56c`](https://github.com/NixOS/nixpkgs/commit/c128869d49b1a477f3392e2a11dead07a8e1f56c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c128869d49b1a477f3392e2a11dead07a8e1f56c..pull/554569/head))
Merge: [`1b7b924374fd2f15dc847dfaa2f84c1b4025d569`](https://github.com/NixOS/nixpkgs/commit/1b7b924374fd2f15dc847dfaa2f84c1b4025d569)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332475129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/545rfgyy9lp1qjkwl280y03sprf9w80p-rgrc-0.6.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lxvp58a0kvvrx737fjw7k2npx1jjp554-rgrc-0.6.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/frg1ilwril6y9ysbl2ks99njvgwgzym7-rgrc-0.6.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rgrc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rgrc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rgrc
