From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino7: 7.5.5 -> 2.5.6
Date: Sun, 25 Oct 2026 12:48:23 +0000
Message-ID: <578779.c6397836445@nixpkgs.nixlore.dev>
In-Reply-To: <578779@nixpkgs.nixlore.dev>
References: <578779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578779#issuecomment-6397836445
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578779`
Commit: [`89829b7f053b6f8fee4606d9f87cc15552853487`](https://github.com/NixOS/nixpkgs/commit/89829b7f053b6f8fee4606d9f87cc15552853487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89829b7f053b6f8fee4606d9f87cc15552853487..pull/578779/head))
Merge: [`ee26eaccd9e0baac329bb87a22c3936288914ee0`](https://github.com/NixOS/nixpkgs/commit/ee26eaccd9e0baac329bb87a22c3936288914ee0)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/40192999697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/fk9wmcblzx42glc2415mb4lxc6qngfxf-chatterino7-2.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/bnzy1x72zhkgip8nl6v78wnk3nkkdym9-chatterino7-2.5.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/224kp50l4x2g0xk382gd0h3gf9y3nh1f-chatterino7-2.5.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- chatterino7

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chatterino7

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chatterino7
