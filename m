From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge-downloader: 0.12.4 -> 0.13.0
Date: Fri, 27 Nov 2026 05:10:29 +0000
Message-ID: <593620.c7210411135@nixpkgs.nixlore.dev>
In-Reply-To: <593620@nixpkgs.nixlore.dev>
References: <593620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593620#issuecomment-7210411135
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593620`
Commit: [`612960aeb81983246ee543f629cde15340ef6a97`](https://github.com/NixOS/nixpkgs/commit/612960aeb81983246ee543f629cde15340ef6a97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/612960aeb81983246ee543f629cde15340ef6a97..pull/593620/head))
Merge: [`57d53dd5415f83ae0321e519a90020510e263157`](https://github.com/NixOS/nixpkgs/commit/57d53dd5415f83ae0321e519a90020510e263157)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45943612025/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2km9xbqi6vcnkfvdhagphbdydpkjli0g-surge-downloader-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfs0sgg6xdmhyj0ab3mqg9aa0s283v8v-surge-downloader-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surge-downloader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surge-downloader

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- surge-downloader
