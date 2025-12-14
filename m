From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] brave: 1.85.111 -> 1.85.116
Date: Sun, 14 Dec 2025 18:45:20 +0000
Message-ID: <470811.c3651803733@nixpkgs.nixlore.dev>
In-Reply-To: <470811@nixpkgs.nixlore.dev>
References: <470811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470811#issuecomment-3651803733
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#470811](https://github.com/NixOS/nixpkgs/pull/470811)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470811`
Commit: [`dc552fc4e56fcba97860070701b19ae62f29d275`](https://github.com/NixOS/nixpkgs/commit/dc552fc4e56fcba97860070701b19ae62f29d275) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc552fc4e56fcba97860070701b19ae62f29d275..pull/470811/head))
Merge: [`81f18ae700180fdff83c819e41d8ba542cb98505`](https://github.com/NixOS/nixpkgs/commit/81f18ae700180fdff83c819e41d8ba542cb98505)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20212414070

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470811-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dq9mda992s56ny7jpq30dmp1dbkfm2z3-brave-1.85.116
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470811-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3p5iiqa927zg0b7292b1c8i1lmvg5bay-brave-1.85.116
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470811-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vjjgjk0jg58554cklay04xw9hairb715-brave-1.85.116
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470811-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9fxjdfcwrbxq9z2qrsfygv9aivjywgzf-brave-1.85.116
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave
