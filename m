From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 24.1.0 -> 24.1.1
Date: Sat, 07 Nov 2026 08:34:55 +0000
Message-ID: <584075.c6704556992@nixpkgs.nixlore.dev>
In-Reply-To: <584075@nixpkgs.nixlore.dev>
References: <584075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584075#issuecomment-6704556992
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 584075`
Commit: [`0a09068882015b2361ccc26d2bf6b91ab6e76cde`](https://github.com/NixOS/nixpkgs/commit/0a09068882015b2361ccc26d2bf6b91ab6e76cde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a09068882015b2361ccc26d2bf6b91ab6e76cde..pull/584075/head))
Merge: [`f23408fc6b4230cf049ce9b9062e3b95fb364ddb`](https://github.com/NixOS/nixpkgs/commit/f23408fc6b4230cf049ce9b9062e3b95fb364ddb)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/42355589915/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/gjxb5a1pn2hgf50i5xssqrq64dx90nvi-git-town-24.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/hhbkjjbhjncry4hjhypaf6yglziqbvd6-git-town-24.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/f2ifsl853yj12zqcrzd09h67br60i57l-git-town-24.1.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- git-town

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- git-town

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- git-town
