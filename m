From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Tue, 01 Sep 2026 20:02:24 +0000
Message-ID: <548416.c5499682125@nixpkgs.nixlore.dev>
In-Reply-To: <548416@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#issuecomment-5499682125
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#548416](https://github.com/NixOS/nixpkgs/pull/548416)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 548416`
Commit: [`fb3670f5df281ec2a4018b55a5ca173b5456444f`](https://github.com/NixOS/nixpkgs/commit/fb3670f5df281ec2a4018b55a5ca173b5456444f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb3670f5df281ec2a4018b55a5ca173b5456444f..pull/548416/head))
Merge: [`bee66e2558825ebf45b3a2d3eb33dbd8ade68d11`](https://github.com/NixOS/nixpkgs/commit/bee66e2558825ebf45b3a2d3eb33dbd8ade68d11)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33550079816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/sawvm0q5gxi4ajs1fvz60xd93lzq1vw8-yaak-2026.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/xyi9z7dxn56vvcws94w693sfx2yq205b-yaak-2026.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yaak
