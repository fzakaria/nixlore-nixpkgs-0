From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: rename to rita-legacy, update src attribute
Date: Fri, 19 Dec 2025 00:34:58 +0000
Message-ID: <472209.c3672873336@nixpkgs.nixlore.dev>
In-Reply-To: <472209@nixpkgs.nixlore.dev>
References: <472209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472209#issuecomment-3672873336
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472209`
Commit: [`92610c8086d908501222209b79bd1440c6be1f20`](https://github.com/NixOS/nixpkgs/commit/92610c8086d908501222209b79bd1440c6be1f20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92610c8086d908501222209b79bd1440c6be1f20..pull/472209/head))
Merge: [`d48430bdff7df3be47378b219e12b3f6d1470d9b`](https://github.com/NixOS/nixpkgs/commit/d48430bdff7df3be47378b219e12b3f6d1470d9b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20355636851

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472209-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472209-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s4yalm1zmp8w5ws5mly13dspzp656sv7-rita-legacy-4.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472209-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4yy18whhwq9hrambipxg1kcbi305pjlk-rita-legacy-4.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472209-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8g4fxzbgnbb11maqlvkaaxqfpgdr30w7-rita-legacy-4.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rita-legacy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rita-legacy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rita-legacy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rita-legacy
