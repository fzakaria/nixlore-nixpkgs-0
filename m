From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: 0.10.0 -> 0.11.0
Date: Sun, 01 Feb 2026 18:54:10 +0000
Message-ID: <485514.c3831757856@nixpkgs.nixlore.dev>
In-Reply-To: <485514@nixpkgs.nixlore.dev>
References: <485514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485514#issuecomment-3831757856
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485514`
Commit: [`2a9ee8a98295b2fee7768c516ee7b08e149c1b10`](https://github.com/NixOS/nixpkgs/commit/2a9ee8a98295b2fee7768c516ee7b08e149c1b10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a9ee8a98295b2fee7768c516ee7b08e149c1b10..pull/485514/head))
Merge: [`af23e01c74a3c2687c4caa0b041f6f1ce8f319ca`](https://github.com/NixOS/nixpkgs/commit/af23e01c74a3c2687c4caa0b041f6f1ce8f319ca)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568283818

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485514-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wnn17b5mqd3kynl9gp6wv2yahb8vvm71-alioth-0.11.0 \
  /nix/store/0hr4827nzamipvnx0bm63lkvryysals8-alioth-0.11.0-debug
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485514-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ypxkij8nnphh7ys0vgrw83l37dni4m1b-alioth-0.11.0 \
  /nix/store/jcf7nw7scky9mwqj3vbh389j9bc3n4gx-alioth-0.11.0-debug
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- alioth
- alioth.debug

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- alioth
- alioth.debug

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
