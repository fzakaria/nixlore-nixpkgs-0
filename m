From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djot-js: run tests
Date: Fri, 14 Nov 2025 14:11:00 +0000
Message-ID: <461590.c3532987375@nixpkgs.nixlore.dev>
In-Reply-To: <461590@nixpkgs.nixlore.dev>
References: <461590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461590#issuecomment-3532987375
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461590`
Commit: [`d10d09b7cd9ad4d2dc1b5260e83c049814f26f70`](https://github.com/NixOS/nixpkgs/commit/d10d09b7cd9ad4d2dc1b5260e83c049814f26f70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d10d09b7cd9ad4d2dc1b5260e83c049814f26f70..pull/461590/head))
Merge: [`a43f3a6af00bf2749b35b042d8845cac3dbb19b0`](https://github.com/NixOS/nixpkgs/commit/a43f3a6af00bf2749b35b042d8845cac3dbb19b0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19366890357

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lc2f417wmg3cfggmhr37kkmbcbyaqkxk-djot-js-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nbv15a9ybssyijldl8m7f5i49dn8ipb8-djot-js-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ji63b64zxnk222m26x78k7vbvy203nj2-djot-js-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vq98vj1b1pd027dpin4g4fyg3xfhxplf-djot-js-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- djot-js

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- djot-js

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djot-js

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djot-js
