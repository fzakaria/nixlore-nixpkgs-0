From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prek: 0.2.20 -> 0.2.30
Date: Sat, 17 Jan 2026 02:12:54 +0000
Message-ID: <480876.c3762508982@nixpkgs.nixlore.dev>
In-Reply-To: <480876@nixpkgs.nixlore.dev>
References: <480876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480876#issuecomment-3762508982
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480876`
Commit: [`9787cd1be72a52346dd8e74c7d9c9775e6e8eed5`](https://github.com/NixOS/nixpkgs/commit/9787cd1be72a52346dd8e74c7d9c9775e6e8eed5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9787cd1be72a52346dd8e74c7d9c9775e6e8eed5..pull/480876/head))
Merge: [`9c51636c2eef348073948fee1f88407e7b2c8ca8`](https://github.com/NixOS/nixpkgs/commit/9c51636c2eef348073948fee1f88407e7b2c8ca8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21086468677

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480876-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bgmgwal79s2q75x0jygmr9qj23696i9x-prek-0.2.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480876-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f0pm7dv00jlrs4pc06gh3c8416677ia8-prek-0.2.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480876-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0mzqmv18gcjfr6fndgy0m6qnl4hkswkz-prek-0.2.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480876-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f0xzyc3lihnmvz10ynd4yh67qlz1q3n7-prek-0.2.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prek

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prek
