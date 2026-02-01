From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tideways-daemon: 1.12.0 -> 1.12.2
Date: Sun, 01 Feb 2026 18:49:18 +0000
Message-ID: <485298.c3831749481@nixpkgs.nixlore.dev>
In-Reply-To: <485298@nixpkgs.nixlore.dev>
References: <485298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485298#issuecomment-3831749481
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485298`
Commit: [`a73fb7e7d5ef9d6b5fb3899341cb4d3a143fb4e8`](https://github.com/NixOS/nixpkgs/commit/a73fb7e7d5ef9d6b5fb3899341cb4d3a143fb4e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a73fb7e7d5ef9d6b5fb3899341cb4d3a143fb4e8..pull/485298/head))
Merge: [`d66b20940eea48b5a05e9351a527a781965f80e5`](https://github.com/NixOS/nixpkgs/commit/d66b20940eea48b5a05e9351a527a781965f80e5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568216154

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b77rwgk7zhavp2bg6a7g4g8by81yxk9r-tideways-daemon-1.12.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485298-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ifpm0a11blqq76h2v5my74s04ws3cvm1-tideways-daemon-1.12.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rk49k3k68qy5q3a6zavkq7bn52q098m8-tideways-daemon-1.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tideways-daemon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tideways-daemon

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tideways-daemon
