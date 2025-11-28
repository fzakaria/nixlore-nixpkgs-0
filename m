From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] eslint: 9.35.0 -> 9.39.1
Date: Fri, 28 Nov 2025 16:01:05 +0000
Message-ID: <465936.c3589803972@nixpkgs.nixlore.dev>
In-Reply-To: <465936@nixpkgs.nixlore.dev>
References: <465936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465936#issuecomment-3589803972
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465936`
Commit: [`141f2b417b65c4d849558f7d8d29d39047477f11`](https://github.com/NixOS/nixpkgs/commit/141f2b417b65c4d849558f7d8d29d39047477f11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/141f2b417b65c4d849558f7d8d29d39047477f11..pull/465936/head))
Merge: [`c26ba47ea384b22c8a71abef8c8e36b3ba14b7df`](https://github.com/NixOS/nixpkgs/commit/c26ba47ea384b22c8a71abef8c8e36b3ba14b7df)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19768549545

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465936-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1c2jwl24xj1kz5hjx8hxl11z9sh38fkv-eslint-9.39.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465936-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hpk8fnfyn33x38lh3mc9pvj1z18cbdgi-eslint-9.39.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465936-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cqmsqq964vknimxin4hi2lz3ahnl1mxj-eslint-9.39.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465936-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pbl1qdk6qp6x18x9f7x4hd46plyij2cc-eslint-9.39.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint
