From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 148.0.7778.178 -> 148.0.7778.215
Date: Wed, 27 May 2026 21:54:33 +0000
Message-ID: <525023.c4558969457@nixpkgs.nixlore.dev>
In-Reply-To: <525023@nixpkgs.nixlore.dev>
References: <525023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525023#issuecomment-4558969457
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525023`
Commit: [`2c044ef431ad5794a6cc4ab1a3b7cbc46c679d5f`](https://github.com/NixOS/nixpkgs/commit/2c044ef431ad5794a6cc4ab1a3b7cbc46c679d5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c044ef431ad5794a6cc4ab1a3b7cbc46c679d5f..pull/525023/head))
Merge: [`d557df2e422c2bb2d2bec2c2e1540781e7745d4d`](https://github.com/NixOS/nixpkgs/commit/d557df2e422c2bb2d2bec2c2e1540781e7745d4d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26540745629

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525023-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/20crh01lwmlq0njl7pfqgq8q26kpdqnn-google-chrome-148.0.7778.215 \
  /nix/store/rmf66bslnk8c5gd1h1a8w8s1y5ms9v2d-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525023-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cwvhpma37c86dki1l6r27hbschlb8zk1-google-chrome-148.0.7778.216 \
  /nix/store/h8ram17mzhwnngca9wk6l9mllj75375l-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525023-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f67pffi1zw8cl2f3smqajwj22w91bcby-google-chrome-148.0.7778.216 \
  /nix/store/c7sfqr57q2jplslnzs6rhbgnf3j0isrb-netflix-via-google-chrome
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
