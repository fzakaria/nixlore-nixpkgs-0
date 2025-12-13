From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] nextcloud-talk-desktop: 2.0.3 -> 2.0.4, add darwin support, fix missing library
Date: Sat, 13 Dec 2025 01:49:10 +0000
Message-ID: <468499.c3648729081@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499#issuecomment-3648729081
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468499`
Commit: [`39fbb7488312e084bf8dcfe86ce74ba351c5d22d`](https://github.com/NixOS/nixpkgs/commit/39fbb7488312e084bf8dcfe86ce74ba351c5d22d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39fbb7488312e084bf8dcfe86ce74ba351c5d22d..pull/468499/head))
Merge: [`1959b98d566874371409900d4d4f573ff378cf97`](https://github.com/NixOS/nixpkgs/commit/1959b98d566874371409900d4d4f573ff378cf97)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20184829358

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468499-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8ic34cvk0mbakq406psg7yhxccgakgzc-nextcloud-talk-desktop-2.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468499-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2rfa9wfbw7vpq7dw3s08fs4rlw65sgns-nextcloud-talk-desktop-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468499-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/912cj6vs0l8z971wffll9linm238b47y-nextcloud-talk-desktop-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop
