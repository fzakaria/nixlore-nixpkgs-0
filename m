From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: drop gtk2
Date: Mon, 02 Nov 2026 12:30:02 +0000
Message-ID: <582210.c6577178391@nixpkgs.nixlore.dev>
In-Reply-To: <582210@nixpkgs.nixlore.dev>
References: <582210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582210#issuecomment-6577178391
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582210`
Commit: [`7f22afb3cce067f755572b02badea85ac04179e3`](https://github.com/NixOS/nixpkgs/commit/7f22afb3cce067f755572b02badea85ac04179e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f22afb3cce067f755572b02badea85ac04179e3..pull/582210/head))
Merge: [`761e492d0e02e11f1502da883bb84e34bbbfc3ad`](https://github.com/NixOS/nixpkgs/commit/761e492d0e02e11f1502da883bb84e34bbbfc3ad)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/41444519506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/6zhv396s20ndkr33nlywzx1a1zx5996c-lutris-0.5.22 \
  /nix/store/3wg60cj5fs3vkp3hyhpl47773bxn0i9v-lutris-0.5.22
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- lutris
- lutris-free

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
