From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] dnglab: 0.7.2 -> 0.8.0
Date: Sun, 25 Oct 2026 15:10:08 +0000
Message-ID: <578829.c6399323444@nixpkgs.nixlore.dev>
In-Reply-To: <578829@nixpkgs.nixlore.dev>
References: <578829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578829#issuecomment-6399323444
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578829`
Commit: [`85853542da2619ffa234942564cb48b1d1403365`](https://github.com/NixOS/nixpkgs/commit/85853542da2619ffa234942564cb48b1d1403365) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85853542da2619ffa234942564cb48b1d1403365..pull/578829/head))
Merge: [`193e693acd228b0e22c7855acb14737c4a1a0e9f`](https://github.com/NixOS/nixpkgs/commit/193e693acd228b0e22c7855acb14737c4a1a0e9f)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/40204686748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/rk8120krxrvxv562ikcnr19qbzlzq6xm-dnglab-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/yc31bici2lrkpfrsfvm46rhp346i0xqn-dnglab-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3jxvwa1mxmmicl38aphr37x5nrxi9r0x-dnglab-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab
