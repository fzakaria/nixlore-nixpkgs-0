From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putzen: 3.3.2 -> 3.3.3
Date: Wed, 22 Jul 2026 12:39:17 +0000
Message-ID: <544531.c5045862677@nixpkgs.nixlore.dev>
In-Reply-To: <544531@nixpkgs.nixlore.dev>
References: <544531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544531#issuecomment-5045862677
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544531`
Commit: [`f8300dea948997b06fbb10b300e4af08d87c737a`](https://github.com/NixOS/nixpkgs/commit/f8300dea948997b06fbb10b300e4af08d87c737a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8300dea948997b06fbb10b300e4af08d87c737a..pull/544531/head))
Merge: [`64096d5ec05bcb58e1dd6cfd62e33de844861999`](https://github.com/NixOS/nixpkgs/commit/64096d5ec05bcb58e1dd6cfd62e33de844861999)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/29920113938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fsnacll0ggz1rhxk14s3ih350zaxcrrs-putzen-3.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/z44aql2wjxhkbw4k8q36pfdmq6wdfkw7-putzen-3.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/19sv9ppywqx0nn9dknmbxi78b75s9zb9-putzen-3.3.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- putzen

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- putzen
