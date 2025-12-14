From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] google-chrome: 143.0.7499.40 -> 143.0.7499.109
Date: Sun, 14 Dec 2025 03:37:28 +0000
Message-ID: <470605.c3650155734@nixpkgs.nixlore.dev>
In-Reply-To: <470605@nixpkgs.nixlore.dev>
References: <470605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470605#issuecomment-3650155734
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470605`
Commit: [`4d43f3563011f2f1cf3022c288b2dfb054de0247`](https://github.com/NixOS/nixpkgs/commit/4d43f3563011f2f1cf3022c288b2dfb054de0247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d43f3563011f2f1cf3022c288b2dfb054de0247..pull/470605/head))
Merge: [`e38acb979a4604dec09e7fb0a45166f8302c6991`](https://github.com/NixOS/nixpkgs/commit/e38acb979a4604dec09e7fb0a45166f8302c6991)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20202033136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470605-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6nj81i7kv1xzx390492c7kiih068vl0c-google-chrome-143.0.7499.109 \
  /nix/store/dhgpv2r9f9ax2zbzmzlmnhsfmazh4z1w-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470605-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5vwjm83y7fsk705nx3njbycdn2z6xyl0-google-chrome-143.0.7499.110 \
  /nix/store/v3gqlaz4y339c5ar9n60w0j90h64563w-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470605-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/07yx1ynw20v7nj0jlj3jwcl7lm2ybrfz-google-chrome-143.0.7499.110 \
  /nix/store/ld8cxr55iidkq6rks2a9llhdf2h1nz86-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
