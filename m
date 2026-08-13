From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runapp: unpin gcc15Stdenv
Date: Thu, 13 Aug 2026 13:34:36 +0000
Message-ID: <552293.c5281135730@nixpkgs.nixlore.dev>
In-Reply-To: <552293@nixpkgs.nixlore.dev>
References: <552293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552293#issuecomment-5281135730
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552293`
Commit: [`22491db39ca42ee14015c516a17d7153bef5691a`](https://github.com/NixOS/nixpkgs/commit/22491db39ca42ee14015c516a17d7153bef5691a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22491db39ca42ee14015c516a17d7153bef5691a..pull/552293/head))
Merge: [`75b6eeb0d9ff7ef62315da79e27f8e9ccc21ae9a`](https://github.com/NixOS/nixpkgs/commit/75b6eeb0d9ff7ef62315da79e27f8e9ccc21ae9a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31705227622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/36hqbi7b8nhrif6sixlxrpifkmvfdq0w-runapp-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bb9xcs8lr1ib6xx5qs7n0my6vxiik0bg-runapp-0.5.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- runapp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- runapp

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
