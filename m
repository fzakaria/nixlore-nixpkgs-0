From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicrox: 3.5.1 -> 3.6.1
Date: Fri, 30 Oct 2026 17:13:30 +0000
Message-ID: <517485.c6528776812@nixpkgs.nixlore.dev>
In-Reply-To: <517485@nixpkgs.nixlore.dev>
References: <517485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517485#issuecomment-6528776812
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 517485 --eval local`
Commit: [`3637249985f7b5806398a4ee9ab0401bb869b4a3`](https://github.com/NixOS/nixpkgs/commit/3637249985f7b5806398a4ee9ab0401bb869b4a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3637249985f7b5806398a4ee9ab0401bb869b4a3..pull/517485/head))
Merge: [`19c8bd5eb9b2ad8c80ed304998b2a492e197b24f`](https://github.com/NixOS/nixpkgs/commit/19c8bd5eb9b2ad8c80ed304998b2a492e197b24f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41095611959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d80iv4gshzarladrj5vlc7aspj24hbqd-antimicrox-3.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkqjbx72wr18a5bc66ivgavsjvpmd6gg-antimicrox-3.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- antimicrox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- antimicrox
