From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: fix NIX_LDFLAGS type error, cleanup
Date: Mon, 05 Jan 2026 02:29:30 +0000
Message-ID: <475478.c3708734795@nixpkgs.nixlore.dev>
In-Reply-To: <475478@nixpkgs.nixlore.dev>
References: <475478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475478#issuecomment-3708734795
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475478`
Commit: [`d3e34cfc657dc0af263f73e7571f7a62cec4c965`](https://github.com/NixOS/nixpkgs/commit/d3e34cfc657dc0af263f73e7571f7a62cec4c965) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3e34cfc657dc0af263f73e7571f7a62cec4c965..pull/475478/head))
Merge: [`4552162fd5f6b31080e85c2bb5e9b49ea253def4`](https://github.com/NixOS/nixpkgs/commit/4552162fd5f6b31080e85c2bb5e9b49ea253def4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20702908716

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hawwrql511rkripli3diyzq5rrjc3l7d-gurk-rs-0.6.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475478-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0i0sd6jr0s4f84rh733czikmb9rvzinr-gurk-rs-0.6.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475478-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yf1h2r7b163s1sxlaf3cikqqq5vismvf-gurk-rs-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/058si5y8zq2v98vhwmh82qxvn065fm3y-gurk-rs-0.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gurk-rs
