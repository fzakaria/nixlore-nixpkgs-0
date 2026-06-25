From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Thu, 25 Jun 2026 06:34:14 +0000
Message-ID: <528328.c4796519170@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-4796519170
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 528328`
Commit: [`09deaeed1de3f0d168a176bbbc9635b640e252e7`](https://github.com/NixOS/nixpkgs/commit/09deaeed1de3f0d168a176bbbc9635b640e252e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09deaeed1de3f0d168a176bbbc9635b640e252e7..pull/528328/head))
Merge: [`505ee4fb25d726f22c812f95726ee26b9725a82c`](https://github.com/NixOS/nixpkgs/commit/505ee4fb25d726f22c812f95726ee26b9725a82c)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/28151374165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/c1hwkiafdgk5q9wrby9q8bk3iws1cn8f-rimsort-1.6.1 \
  /nix/store/62a47kbq3y2spkgiz58p4fdqidnn7g36-python3.14-steamworkspy-1.5.6-unstable-2026-06-18 \
  /nix/store/r32y08v9p74ylhb8am1pvgx92vkxhrjx-python3.13-steamworkspy-1.5.6-unstable-2026-06-18-dist \
  /nix/store/9hm14s8brs0kq1vk5332hnfnja6fywp5-python3.13-steamworkspy-1.5.6-unstable-2026-06-18 \
  /nix/store/a4gjcglf576zdp4nkql19vbnxs02kiic-python3.14-steamworkspy-1.5.6-unstable-2026-06-18-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.steamworkspy
- python314Packages.steamworkspy
- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
