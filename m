From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conda: 25.11.1 -> 26.1.0
Date: Thu, 12 Feb 2026 00:31:22 +0000
Message-ID: <485628.c3887981853@nixpkgs.nixlore.dev>
In-Reply-To: <485628@nixpkgs.nixlore.dev>
References: <485628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485628#issuecomment-3887981853
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485628`
Commit: [`8932ef99d7dd2c87fb90e7182af6510420778fd5`](https://github.com/NixOS/nixpkgs/commit/8932ef99d7dd2c87fb90e7182af6510420778fd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8932ef99d7dd2c87fb90e7182af6510420778fd5..pull/485628/head))
Merge: [`b45a8c9edda1160501fccc112c23a5c4028daf33`](https://github.com/NixOS/nixpkgs/commit/b45a8c9edda1160501fccc112c23a5c4028daf33)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21928453075

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485628-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6hhhq9sxbvi21vpr96ls040yg17fsdr4-python3.13-conda-26.1.0 \
  /nix/store/vdp4ch4c0dkf8m5n1jv0kzlfl37ir95l-python3.13-conda-26.1.0-dist \
  /nix/store/i6z7mcx7nr4dirhb71f53svcqhkvp3ib-python3.14-conda-26.1.0 \
  /nix/store/ag2qafvlvrq307wf1ivilnpa1nc74cmq-python3.14-conda-26.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485628-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/szyjb8430vqry28v6z148h0fw55g0gas-python3.13-conda-26.1.0 \
  /nix/store/gn6hrg4jmn4j8jn9gghs4p3xh4jh6izs-python3.13-conda-26.1.0-dist \
  /nix/store/8279vad4fwxs99kza5h6laxw91pyas3w-python3.14-conda-26.1.0 \
  /nix/store/4ag7ax5s2wm0nndm36szl9yjg0dk0qxh-python3.14-conda-26.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485628-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y9z3z1zx6kqwzxd7wv42g97wzi0y0nyb-python3.13-conda-26.1.0 \
  /nix/store/n35p46aqa8mhmij5yxxiklps1m98srr7-python3.13-conda-26.1.0-dist \
  /nix/store/vq6x090snfz422g9szhq4sc4aj7fd7a9-python3.14-conda-26.1.0 \
  /nix/store/jm0z2p2ad9wzaf4pydxcadz8mx808rz1-python3.14-conda-26.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485628-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pnyp1rf38ns616gjwpq7aiw8pmnwz7ah-python3.13-conda-26.1.0 \
  /nix/store/6lczy0bfjfwzj0mm62ymwl566c3jsjlg-python3.13-conda-26.1.0-dist \
  /nix/store/73dfpk7zn717if327lvs9wkbgbsxnkn3-python3.14-conda-26.1.0 \
  /nix/store/zfxf5pajdm7igfz2yb19qkgpmbsy903g-python3.14-conda-26.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist
