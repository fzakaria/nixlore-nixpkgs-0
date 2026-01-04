From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gorm-gentool: fix go 1.25 build error by explicitly using buildGo124Module
Date: Sun, 04 Jan 2026 16:39:19 +0000
Message-ID: <475679.c3708234929@nixpkgs.nixlore.dev>
In-Reply-To: <475679@nixpkgs.nixlore.dev>
References: <475679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475679#issuecomment-3708234929
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475679`
Commit: [`5da6bcc4e2fa1bf74122bc4e68e267b1975a3954`](https://github.com/NixOS/nixpkgs/commit/5da6bcc4e2fa1bf74122bc4e68e267b1975a3954) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5da6bcc4e2fa1bf74122bc4e68e267b1975a3954..pull/475679/head))
Merge: [`19c7f4636a6d1d15294ef293eb9faa8d2199f0e4`](https://github.com/NixOS/nixpkgs/commit/19c7f4636a6d1d15294ef293eb9faa8d2199f0e4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695877558

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475679-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f9cmxnw1758kp625fdd8qc4qi4wi805f-gorm-gentool-0.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475679-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0ikqnncj9zgpfvnm4g3px38yqikq08ra-gorm-gentool-0.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475679-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5d6k7mffbhr0ljf3k7nbaj6y2pm9va42-gorm-gentool-0.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475679-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mfhrgn54x87zcsl0gdqxw39g6xyrqhf4-gorm-gentool-0.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gorm-gentool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gorm-gentool

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gorm-gentool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gorm-gentool
