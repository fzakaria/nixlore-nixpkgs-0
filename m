From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 145.0.7632.116 -> 145.0.7632.159
Date: Tue, 03 Mar 2026 22:32:59 +0000
Message-ID: <496346.c3993978895@nixpkgs.nixlore.dev>
In-Reply-To: <496346@nixpkgs.nixlore.dev>
References: <496346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496346#issuecomment-3993978895
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496346`
Commit: [`ae4d4b41632b1a38ae4292bd6abd8b86d183e372`](https://github.com/NixOS/nixpkgs/commit/ae4d4b41632b1a38ae4292bd6abd8b86d183e372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae4d4b41632b1a38ae4292bd6abd8b86d183e372..pull/496346/head))
Merge: [`b3347f1627643b1830096a740b2f1d1b25bef329`](https://github.com/NixOS/nixpkgs/commit/b3347f1627643b1830096a740b2f1d1b25bef329)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22645632986

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496346-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gvfis4ziik6vjn4b74nv27jjgp7xpzcl-google-chrome-145.0.7632.159 \
  /nix/store/l0gsdw3bzw9ic0qvhk1jv3gnw43yr2hy-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496346-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x4rgpgwnnp3vsqa0zv1178yq58acraqn-google-chrome-145.0.7632.160 \
  /nix/store/lf4aqp8zyhyx677rnj4yclj6mc6alw85-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496346-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jxanjn5zgqwmc8lj8b4p9sslvvk13ib3-google-chrome-145.0.7632.160 \
  /nix/store/284xkrvc044l3xi0hx4h2p7dgk3k4jdq-netflix-via-google-chrome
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
