From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090-fa: fix patch hash mismatch
Date: Sun, 22 Feb 2026 23:39:35 +0000
Message-ID: <493162.c3941924576@nixpkgs.nixlore.dev>
In-Reply-To: <493162@nixpkgs.nixlore.dev>
References: <493162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493162#issuecomment-3941924576
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493162`
Commit: [`292c1728b3b758eb169159fab85f034379ab19a8`](https://github.com/NixOS/nixpkgs/commit/292c1728b3b758eb169159fab85f034379ab19a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/292c1728b3b758eb169159fab85f034379ab19a8..pull/493162/head))
Merge: [`6af462297494e3b36b52fc876dc9c2d8e1dbef5f`](https://github.com/NixOS/nixpkgs/commit/6af462297494e3b36b52fc876dc9c2d8e1dbef5f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22287793571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493162-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mw5b7g5fzxm0rl9nilj6jd4y5als1w3b-dump1090-10.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493162-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f3k4qgp8lw0lnv2rjy1j5c3181m454l2-dump1090-10.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493162-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0j253ararf48mhbyzj6j0lwinb8hnry6-dump1090-10.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493162-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jaav5cn1a4ka8qxw9mfppc9lapd5dr32-dump1090-10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dump1090-fa
