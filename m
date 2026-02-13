From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 145.0.7632.67/68 -> 145.0.7632.75/76
Date: Fri, 13 Feb 2026 23:37:42 +0000
Message-ID: <490257.c3900104268@nixpkgs.nixlore.dev>
In-Reply-To: <490257@nixpkgs.nixlore.dev>
References: <490257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490257#issuecomment-3900104268
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490257`
Commit: [`9b8bde84368f2ec950dabaac3b188d7b4432a398`](https://github.com/NixOS/nixpkgs/commit/9b8bde84368f2ec950dabaac3b188d7b4432a398) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b8bde84368f2ec950dabaac3b188d7b4432a398..pull/490257/head))
Merge: [`2f03d7769159e1601c9c9f13637cf40ff3569f7f`](https://github.com/NixOS/nixpkgs/commit/2f03d7769159e1601c9c9f13637cf40ff3569f7f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22006412917

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490257-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hpfv261d4b5f3b74gxdn1yd85qydqn9a-google-chrome-145.0.7632.75 \
  /nix/store/66zg0vcn0p0y3cas1ksp85z5gl84hlvq-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490257-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6k3nvpwv0hg2xg0hc1mqmd5si4ck4jlj-google-chrome-145.0.7632.76 \
  /nix/store/94c2akrs4llh7ygw4137hm3li4c37ddn-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490257-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cfzjphw0lwrgrzza9rqgfd0vnwx4jldg-google-chrome-145.0.7632.76 \
  /nix/store/ayr05aw97slxvqwz3n9g74z6jcdj2cij-netflix-via-google-chrome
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
