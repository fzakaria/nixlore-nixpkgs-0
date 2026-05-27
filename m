From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 148.0.7778.178 -> 148.0.7778.215
Date: Wed, 27 May 2026 22:39:04 +0000
Message-ID: <525047.c4559217864@nixpkgs.nixlore.dev>
In-Reply-To: <525047@nixpkgs.nixlore.dev>
References: <525047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525047#issuecomment-4559217864
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525047`
Commit: [`d8b97a63f92317d72cc935a934bc057af5696b65`](https://github.com/NixOS/nixpkgs/commit/d8b97a63f92317d72cc935a934bc057af5696b65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8b97a63f92317d72cc935a934bc057af5696b65..pull/525047/head))
Merge: [`c872ca5b1ecc1e740a79e1d6f8007bba6daa4e3d`](https://github.com/NixOS/nixpkgs/commit/c872ca5b1ecc1e740a79e1d6f8007bba6daa4e3d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26542715782

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525047-x86_64-linux \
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
nix-store -r --add-root nixpkgs-pr-525047-x86_64-darwin \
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
nix-store -r --add-root nixpkgs-pr-525047-aarch64-darwin \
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
