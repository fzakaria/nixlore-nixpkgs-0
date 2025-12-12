From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openutau: 0.1.529 -> 0.1.565
Date: Fri, 12 Dec 2025 23:28:55 +0000
Message-ID: <467767.c3648500085@nixpkgs.nixlore.dev>
In-Reply-To: <467767@nixpkgs.nixlore.dev>
References: <467767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467767#issuecomment-3648500085
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467767`
Commit: [`3fa363e096d3fb9db79f8a7a3b21e108707db896`](https://github.com/NixOS/nixpkgs/commit/3fa363e096d3fb9db79f8a7a3b21e108707db896) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fa363e096d3fb9db79f8a7a3b21e108707db896..pull/467767/head))
Merge: [`024a29768f8bbd1bbf49702e176e93be0da42ab1`](https://github.com/NixOS/nixpkgs/commit/024a29768f8bbd1bbf49702e176e93be0da42ab1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20182681251

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467767-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qfapwzywl0bz66ya9c4f55a0gm4g5n6q-OpenUtau-0.1.565
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467767-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ilxc7p36blpiwy73rkbgqaw9asqvglnl-OpenUtau-0.1.565
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openutau

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openutau

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openutau

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openutau
