From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 2.17.1 -> 2.19.0
Date: Wed, 04 Nov 2026 13:26:19 +0000
Message-ID: <582942.c6631837200@nixpkgs.nixlore.dev>
In-Reply-To: <582942@nixpkgs.nixlore.dev>
References: <582942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582942#issuecomment-6631837200
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582942`
Commit: [`4004ab39718b0421087b71d332c38774741282a2`](https://github.com/NixOS/nixpkgs/commit/4004ab39718b0421087b71d332c38774741282a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4004ab39718b0421087b71d332c38774741282a2..pull/582942/head))
Merge: [`4d152a3a8e803b5f6ff240cec091561d25f65b1d`](https://github.com/NixOS/nixpkgs/commit/4d152a3a8e803b5f6ff240cec091561d25f65b1d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41836986971/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/pfnmj7ki11frhgmcq7lv55fpziv0qklg-goreleaser-2.19.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- goreleaser

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goreleaser
