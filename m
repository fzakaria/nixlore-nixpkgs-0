From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Tue, 02 Jun 2026 07:07:23 +0000
Message-ID: <520906.c4599617351@nixpkgs.nixlore.dev>
In-Reply-To: <520906@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#issuecomment-4599617351
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520906`
Commit: [`09b1c356d1435b223e9e29262e0d8ae954242c76`](https://github.com/NixOS/nixpkgs/commit/09b1c356d1435b223e9e29262e0d8ae954242c76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09b1c356d1435b223e9e29262e0d8ae954242c76..pull/520906/head))
Merge: [`817c0f242b8b5e121fc0e6d8ff54c133748ade3e`](https://github.com/NixOS/nixpkgs/commit/817c0f242b8b5e121fc0e6d8ff54c133748ade3e)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/26803831593

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520906-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/cm49rkf8rb5pd2hsiiiz02c7q5lhhca9-anytype-heart-0.50.4 \
  /nix/store/1bsg8d6w5frvkcx61y7png8igqq4bhf0-anytype-0.55.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520906-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sndj5b27wnlv30v8xxs0jl7pi1w5sjxc-anytype-0.55.4 \
  /nix/store/zp9jb5cmjnbqvyg2vas3wyfyz9xrnw8b-anytype-heart-0.50.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
