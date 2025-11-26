From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] licensed: regenerate lockfiles
Date: Wed, 26 Nov 2025 03:04:36 +0000
Message-ID: <465133.c3578751530@nixpkgs.nixlore.dev>
In-Reply-To: <465133@nixpkgs.nixlore.dev>
References: <465133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465133#issuecomment-3578751530
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465133`
Commit: [`da399a9cca2dee0f81fcb5d0d0106e0646a2ea18`](https://github.com/NixOS/nixpkgs/commit/da399a9cca2dee0f81fcb5d0d0106e0646a2ea18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da399a9cca2dee0f81fcb5d0d0106e0646a2ea18..pull/465133/head))
Merge: [`c2e5b2948ad23be5b89b214075ffccb622c5dd88`](https://github.com/NixOS/nixpkgs/commit/c2e5b2948ad23be5b89b214075ffccb622c5dd88)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19691045350

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465133-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i5q5fgaxwdqxgfhg3ps0d046szb0cqab-licensed-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465133-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wn33ccss5qsiinqniwdinj2894fq43fn-licensed-5.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
