From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype: 0.56.1 -> 0.56.5
Date: Wed, 26 Aug 2026 07:08:05 +0000
Message-ID: <556648.c5421824138@nixpkgs.nixlore.dev>
In-Reply-To: <556648@nixpkgs.nixlore.dev>
References: <556648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556648#issuecomment-5421824138
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556648`
Commit: [`a4d7f74dea4dcc62ccbb278b7db9de81255fae29`](https://github.com/NixOS/nixpkgs/commit/a4d7f74dea4dcc62ccbb278b7db9de81255fae29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4d7f74dea4dcc62ccbb278b7db9de81255fae29..pull/556648/head))
Merge: [`1092d97474421b62f5bf649f87126a9d0d880597`](https://github.com/NixOS/nixpkgs/commit/1092d97474421b62f5bf649f87126a9d0d880597)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/32940476485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6dk3bgryz12c95b81lcxwm28lk5b37r2-anytype-0.56.5 \
  /nix/store/v9yia2qsl6nxyang02nbymffvnvcgwbx-anytype-heart-0.51.0-rc1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/x67p5d6pzb8gss8zf5xhjv5bb0arqsf6-anytype-heart-0.51.0-rc1 \
  /nix/store/wfgc87f7n4zk6rlcag37ihx605pacjr6-anytype-0.56.5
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
