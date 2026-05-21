From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpy-utils: drop fusepy, modernize derivation and unbreak on darwin
Date: Thu, 21 May 2026 08:19:10 +0000
Message-ID: <522549.c4506178590@nixpkgs.nixlore.dev>
In-Reply-To: <522549@nixpkgs.nixlore.dev>
References: <522549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522549#issuecomment-4506178590
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522549`
Commit: [`01bd12be51cc6f62c25fb9394b2d6f0c8539fb6e`](https://github.com/NixOS/nixpkgs/commit/01bd12be51cc6f62c25fb9394b2d6f0c8539fb6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01bd12be51cc6f62c25fb9394b2d6f0c8539fb6e..pull/522549/head))
Merge: [`6448734b8bda4a30031e552fcffb037870036d53`](https://github.com/NixOS/nixpkgs/commit/6448734b8bda4a30031e552fcffb037870036d53)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/26213980285

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522549-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/v7q2qylcrzzjjnvbnrq68bjydfx0j7dr-mpy-utils-0.1.13 \
  /nix/store/s1rbhy813r204spxjx9skpmwmj9ifsds-mpy-utils-0.1.13-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522549-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/l1ck4n2ly6m0vwk7s9wkjy7hmk3pg76r-mpy-utils-0.1.13 \
  /nix/store/byyd3vqgmb1vkl62badybigb672ai45n-mpy-utils-0.1.13-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522549-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5ks3pm35bn37i4h1fszx88wl87h1idkq-mpy-utils-0.1.13 \
  /nix/store/ryk925p0wi9cz3v0qbbs1d6k964zy552-mpy-utils-0.1.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522549-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/0axv34zyjqpvhj70y9j6wismvvcndcm5-mpy-utils-0.1.13 \
  /nix/store/j3bfi6wds4frwqhzcwifxmrkx3lfqc9n-mpy-utils-0.1.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mpy-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpy-utils

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mpy-utils

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mpy-utils
