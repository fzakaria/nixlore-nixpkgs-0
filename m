From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mainsail: 2.18.2 -> 2.19.0
Date: Fri, 23 Oct 2026 05:12:47 +0000
Message-ID: <557287.c6357925081@nixpkgs.nixlore.dev>
In-Reply-To: <557287@nixpkgs.nixlore.dev>
References: <557287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557287#issuecomment-6357925081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557287`
Commit: [`389b7f633cea9c8272452a4240d6e01e30f911c7`](https://github.com/NixOS/nixpkgs/commit/389b7f633cea9c8272452a4240d6e01e30f911c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/389b7f633cea9c8272452a4240d6e01e30f911c7..pull/557287/head))
Merge: [`f6b89152b5af1df847e87c2b0de76dde51e543f4`](https://github.com/NixOS/nixpkgs/commit/f6b89152b5af1df847e87c2b0de76dde51e543f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39904172896/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qy5c1lsw2k2nw6f1ns3k5q4qclhrmwif-mainsail-2.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp1bs3yr2mwyg1f1s55hjip2kgfydhaq-mainsail-2.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mainsail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mainsail

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
