From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype: Raise memory limit for Node.js build
Date: Thu, 18 Jun 2026 04:47:50 +0000
Message-ID: <532871.c4738120894@nixpkgs.nixlore.dev>
In-Reply-To: <532871@nixpkgs.nixlore.dev>
References: <532871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532871#issuecomment-4738120894
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532871`
Commit: [`dd75e106e9a19e8fa552562646c87ccdf99a8201`](https://github.com/NixOS/nixpkgs/commit/dd75e106e9a19e8fa552562646c87ccdf99a8201) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd75e106e9a19e8fa552562646c87ccdf99a8201..pull/532871/head))
Merge: [`df6a9f228e9b93ce9f29bc242ff3d43ce8ce4991`](https://github.com/NixOS/nixpkgs/commit/df6a9f228e9b93ce9f29bc242ff3d43ce8ce4991)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27736980127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2lpsaakfrkkmq9n7j2nc3isvzl9dzgwp-anytype-0.55.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/50qrc08a9p4rxnwq0xf5vribg5868hvh-anytype-0.55.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
