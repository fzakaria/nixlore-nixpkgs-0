From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmusctl: 1.20.0 -> 1.21.0
Date: Mon, 22 Dec 2025 19:55:47 +0000
Message-ID: <473207.c3683953649@nixpkgs.nixlore.dev>
In-Reply-To: <473207@nixpkgs.nixlore.dev>
References: <473207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473207#issuecomment-3683953649
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473207`
Commit: [`bf6912d7e654c455711c5277177af28afdb052b4`](https://github.com/NixOS/nixpkgs/commit/bf6912d7e654c455711c5277177af28afdb052b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf6912d7e654c455711c5277177af28afdb052b4..pull/473207/head))
Merge: [`3461053c42b32ffba5ca0f1adbede81690db5ba9`](https://github.com/NixOS/nixpkgs/commit/3461053c42b32ffba5ca0f1adbede81690db5ba9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442143432

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473207-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h3c2hz4i7f7w4pw9xdrfznsj9jxf5r4f-litmusctl-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473207-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y3a3fc4n4vshvh5syq9mk9871jrg4khs-litmusctl-1.21.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473207-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hiqwp2i589j7fs3alc0ry03jr41gbk6y-litmusctl-1.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473207-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/356shc9pgzw1b52sn95mp1b234mqhz8l-litmusctl-1.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- litmusctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- litmusctl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- litmusctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- litmusctl
