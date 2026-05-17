From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.19.1 -> 4.20.1
Date: Sun, 17 May 2026 04:06:49 +0000
Message-ID: <517599.c4469271687@nixpkgs.nixlore.dev>
In-Reply-To: <517599@nixpkgs.nixlore.dev>
References: <517599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517599#issuecomment-4469271687
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#517599](https://github.com/NixOS/nixpkgs/pull/517599)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517599`
Commit: [`9806278c9a570a7e818ccc4e0ad517e5d66cb37b`](https://github.com/NixOS/nixpkgs/commit/9806278c9a570a7e818ccc4e0ad517e5d66cb37b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9806278c9a570a7e818ccc4e0ad517e5d66cb37b..pull/517599/head))
Merge: [`860b2c3da8ba84ac81ed763ebec2bf9600da1604`](https://github.com/NixOS/nixpkgs/commit/860b2c3da8ba84ac81ed763ebec2bf9600da1604)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25969455964

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517599-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ac60lwrkcm7fcng2nh6lvdrlrlv72xrm-mudlet-4.20.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517599-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/adna59zr6cw9jd9qchg9qfqdajq38fd0-mudlet-4.20.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517599-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zng75l46jg6l23wqq0c3hdih2jl0pp4p-mudlet-4.20.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517599-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/amllhggwrrmjzj49xmg5qi7pm00zdrp2-mudlet-4.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mudlet

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mudlet

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mudlet
