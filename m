From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.upnext: 1.1.9+matrix.1 -> 1.3.4
Date: Fri, 30 Oct 2026 08:56:11 +0000
Message-ID: <579619.c6518933179@nixpkgs.nixlore.dev>
In-Reply-To: <579619@nixpkgs.nixlore.dev>
References: <579619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579619#issuecomment-6518933179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579619`
Commit: [`3cbc65f2467ef7c8df3e5384861d76dff6bc32d7`](https://github.com/NixOS/nixpkgs/commit/3cbc65f2467ef7c8df3e5384861d76dff6bc32d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cbc65f2467ef7c8df3e5384861d76dff6bc32d7..pull/579619/head))
Merge: [`853fbd2e6e042f48ae43b4fde6f70407e0f86714`](https://github.com/NixOS/nixpkgs/commit/853fbd2e6e042f48ae43b4fde6f70407e0f86714)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41028640010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g32mgswm3c0lj4mxfcp6p8w99wfprabf-kodi-upnext-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3d6x889mh06qqw54v7fc6wfm2q6d57lk-kodi-upnext-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnj1sz6xhrdg8sjpiibbhpb0d19flj6n-kodi-upnext-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.upnext

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.upnext

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kodiPackages.upnext
