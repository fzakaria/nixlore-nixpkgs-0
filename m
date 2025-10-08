From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.50.4 -> 0.50.5
Date: Wed, 08 Oct 2025 18:50:35 +0000
Message-ID: <450021.c3382803235@nixpkgs.nixlore.dev>
In-Reply-To: <450021@nixpkgs.nixlore.dev>
References: <450021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450021#issuecomment-3382803235
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450021`
Commit: [`07735e374ad86f0205d5fdefbe47dd9215e9db3f`](https://github.com/NixOS/nixpkgs/commit/07735e374ad86f0205d5fdefbe47dd9215e9db3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07735e374ad86f0205d5fdefbe47dd9215e9db3f..pull/450021/head))
Merge: [`10316472355286b95d5e7e8443feaac6b62fc6ac`](https://github.com/NixOS/nixpkgs/commit/10316472355286b95d5e7e8443feaac6b62fc6ac)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18354688274

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450021-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zc7m5fs24qzb5zgls70pbn35v5piwpgi-anytype-heart-0.44.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450021-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/39cap8phgdg1wik7kygjy4n5im65ib7c-anytype-heart-0.44.5
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- anytype

  :white_check_mark: 1 package built:

- anytype-heart

---
### `aarch64-linux`

  :x: 1 package failed to build:

- anytype

  :white_check_mark: 1 package built:

- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
