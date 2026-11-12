From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Thu, 12 Nov 2026 15:31:39 +0000
Message-ID: <581925.c6827954800@nixpkgs.nixlore.dev>
In-Reply-To: <581925@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#issuecomment-6827954800
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581925`
Commit: [`133963374d11c7b20af81a26d4629d2729db2470`](https://github.com/NixOS/nixpkgs/commit/133963374d11c7b20af81a26d4629d2729db2470) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/133963374d11c7b20af81a26d4629d2729db2470..pull/581925/head))
Merge: [`c351a4a2a97f2b01af7507f5ee32492608b7aa66`](https://github.com/NixOS/nixpkgs/commit/c351a4a2a97f2b01af7507f5ee32492608b7aa66)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/43247910263/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rrwrjg0l8qwi1krpb2ys9fkc2zrsyq78-trios-1.7.0 \
  /nix/store/4fkygxx1yd7rsh841i46183vsc8rz1hg-trios-1.7.0-pubcache \
  /nix/store/ajmh6x52pfmy9bxjxf3h7pzjvzy24y0g-trios-1.7.0-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/h3vgbk32spfby38f238if1n3amdbyzzf-trios-1.7.0-pubcache \
  /nix/store/sivzhy2szi03fdf928jkjkz63zgw3lcz-trios-1.7.0 \
  /nix/store/9vpkqz21pcxmhlc5bwf7xb2rchc5fmq3-trios-1.7.0-debug
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- trios

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- trios

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
