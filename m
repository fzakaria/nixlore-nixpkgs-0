From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: fix build
Date: Thu, 01 Oct 2026 02:25:04 +0000
Message-ID: <568722.c5923478863@nixpkgs.nixlore.dev>
In-Reply-To: <568722@nixpkgs.nixlore.dev>
References: <568722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568722#issuecomment-5923478863
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568722`
Commit: [`7eb4b12c8e2a8ad57f44e95d070fa8424c51f35c`](https://github.com/NixOS/nixpkgs/commit/7eb4b12c8e2a8ad57f44e95d070fa8424c51f35c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eb4b12c8e2a8ad57f44e95d070fa8424c51f35c..pull/568722/head))
Merge: [`acd026393f8c4b42fdcc71cc2d2d69ec4f7f95b1`](https://github.com/NixOS/nixpkgs/commit/acd026393f8c4b42fdcc71cc2d2d69ec4f7f95b1)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/36804159141/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/598g9n2b9dxk9ix0ngdwr6h7rr7hq8hk-feather-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/b2mlkn76b863ysvrgbaai3yzkqxihyd7-feather-2.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feather

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feather

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
