From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knope: 0.22.4 -> 0.23.0
Date: Tue, 26 May 2026 00:10:40 +0000
Message-ID: <524248.c4538283337@nixpkgs.nixlore.dev>
In-Reply-To: <524248@nixpkgs.nixlore.dev>
References: <524248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524248#issuecomment-4538283337
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524248`
Commit: [`6e37eb9217999c44f35ba2b7d8e61d0fa43e5097`](https://github.com/NixOS/nixpkgs/commit/6e37eb9217999c44f35ba2b7d8e61d0fa43e5097) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e37eb9217999c44f35ba2b7d8e61d0fa43e5097..pull/524248/head))
Merge: [`05ed5e7520ae1ae5a6b676f8a6ba4af876804ca7`](https://github.com/NixOS/nixpkgs/commit/05ed5e7520ae1ae5a6b676f8a6ba4af876804ca7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26424539275

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524248-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/33lzbb4rmn31vd87zs8fli3x2f9mxys0-knope-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524248-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ka6m4wgx1a3pr54hpw866aahyfd5c920-knope-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524248-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/28bbp76088cgzlgafii2v02wkmp4qfz8-knope-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524248-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bimrl04b36x1z00g1y91rp3myk7mj3qy-knope-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- knope
