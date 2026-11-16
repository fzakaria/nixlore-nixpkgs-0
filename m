From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dnglab: add shell completions and manpages
Date: Mon, 16 Nov 2026 23:23:03 +0000
Message-ID: <589216.c6932417331@nixpkgs.nixlore.dev>
In-Reply-To: <589216@nixpkgs.nixlore.dev>
References: <589216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589216#issuecomment-6932417331
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589216`
Commit: [`98516ad5a0fe651c994e8b1433fabcbb063c4132`](https://github.com/NixOS/nixpkgs/commit/98516ad5a0fe651c994e8b1433fabcbb063c4132) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98516ad5a0fe651c994e8b1433fabcbb063c4132..pull/589216/head))
Merge: [`56389370cb97e642f8a2fdcbfb18917a91e8c62b`](https://github.com/NixOS/nixpkgs/commit/56389370cb97e642f8a2fdcbfb18917a91e8c62b)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/43976004402/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/mc6a9b0m20xsx13hicmlgm65qqhiivwd-dnglab-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/0q5illw8f3hirkwf9l1mhi45gvdflc98-dnglab-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/fd7ij3bnxnrqianw81rj2afbypm4b0sg-dnglab-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/39kdrs870lhwh2pvs8qnys7z6nyyyxi8-dnglab-0.8.0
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
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab
