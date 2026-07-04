From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: modernize a bit
Date: Sat, 04 Jul 2026 08:12:48 +0000
Message-ID: <536566.c4881253096@nixpkgs.nixlore.dev>
In-Reply-To: <536566@nixpkgs.nixlore.dev>
References: <536566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536566#issuecomment-4881253096
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 536566`
Commit: [`7885989077cab5900acbe114fc5722da845e2da2`](https://github.com/NixOS/nixpkgs/commit/7885989077cab5900acbe114fc5722da845e2da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7885989077cab5900acbe114fc5722da845e2da2..pull/536566/head))
Merge: [`09bccd333946000ead6982c1e7e8b808c575cd77`](https://github.com/NixOS/nixpkgs/commit/09bccd333946000ead6982c1e7e8b808c575cd77)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/28699992912/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gl27wfjfpdwbx2q9cggddnz5a6ds942y-minikube-1.38.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r3kcfahx3m14wyfmx5ld32g7klf8ndfa-minikube-1.38.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vpyy4xapjax62fsk81gr92npng1x1zy6-minikube-1.38.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minikube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- minikube

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- minikube
