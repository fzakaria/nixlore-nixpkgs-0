From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 147.0.7727.55 -> 147.0.7727.101
Date: Wed, 15 Apr 2026 21:01:40 +0000
Message-ID: <510412.c4255445933@nixpkgs.nixlore.dev>
In-Reply-To: <510412@nixpkgs.nixlore.dev>
References: <510412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510412#issuecomment-4255445933
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510412`
Commit: [`467b096e9243e9f4d7e93a7d01622b1f9c80e9ed`](https://github.com/NixOS/nixpkgs/commit/467b096e9243e9f4d7e93a7d01622b1f9c80e9ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/467b096e9243e9f4d7e93a7d01622b1f9c80e9ed..pull/510412/head))
Merge: [`d5bf9309868cec1dcf4cd0df8f39b17f011bfc0c`](https://github.com/NixOS/nixpkgs/commit/d5bf9309868cec1dcf4cd0df8f39b17f011bfc0c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24477987692

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510412-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d353y5jnirwjpibab1wa9z47v16i5p87-google-chrome-147.0.7727.101 \
  /nix/store/fzwgx5mphg5akq6ybc0qmgdqqv1155dh-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510412-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jg809r85l219vj7wrni4pykkag2d4sbq-google-chrome-147.0.7727.102 \
  /nix/store/8573cyjyfmsmk7yqxpsxk1i3lyhsm567-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510412-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hkrjzna156v4n7hp9df6yi9qjc5mg82y-google-chrome-147.0.7727.102 \
  /nix/store/4v0sjj30v1d181z55mwy92v48ixj10y1-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
