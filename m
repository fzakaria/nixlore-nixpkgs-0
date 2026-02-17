From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtree: 1.13.3 -> 1.13.5, adopt
Date: Tue, 17 Feb 2026 22:03:37 +0000
Message-ID: <490848.c3917307100@nixpkgs.nixlore.dev>
In-Reply-To: <490848@nixpkgs.nixlore.dev>
References: <490848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490848#issuecomment-3917307100
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490848`
Commit: [`f74f7b3d3ca40d50a369598ccca758b746b99591`](https://github.com/NixOS/nixpkgs/commit/f74f7b3d3ca40d50a369598ccca758b746b99591) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f74f7b3d3ca40d50a369598ccca758b746b99591..pull/490848/head))
Merge: [`1d4223a15fcd6ff5c0e168be0119688732b5c5aa`](https://github.com/NixOS/nixpkgs/commit/1d4223a15fcd6ff5c0e168be0119688732b5c5aa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22117316230

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490848-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/38s6dpvw47ck70i7imyh7gb6yrxlsgp4-gtree-1.13.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490848-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gb133v8qh5xmwhnvv0dcf0k9zrs8kifg-gtree-1.13.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490848-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/334svcnyqvhcyb2vawv9bgb670b581d8-gtree-1.13.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490848-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6jhsf5c9cwrn5bmg3xd5wjnw7hv95w9z-gtree-1.13.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gtree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gtree

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gtree

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gtree
