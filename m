From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dipc: 1.0.0 -> 1.1.0
Date: Mon, 22 Dec 2025 22:59:04 +0000
Message-ID: <472612.c3684466569@nixpkgs.nixlore.dev>
In-Reply-To: <472612@nixpkgs.nixlore.dev>
References: <472612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472612#issuecomment-3684466569
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472612`
Commit: [`df9f124b6925d2fc3800de2eb927cc4980af4779`](https://github.com/NixOS/nixpkgs/commit/df9f124b6925d2fc3800de2eb927cc4980af4779) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df9f124b6925d2fc3800de2eb927cc4980af4779..pull/472612/head))
Merge: [`6c811b0099fb8d4b8cea6572b40d438f46000aff`](https://github.com/NixOS/nixpkgs/commit/6c811b0099fb8d4b8cea6572b40d438f46000aff)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444717485

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472612-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i58kw33z7qa5q52dkn7i9njkdnzg27dc-dipc-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472612-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cjrrgpy7xx54zavg6i7dgyjpji5yxaja-dipc-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472612-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r03dgkh5r10k63lxa5wgw16ryznmss6j-dipc-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472612-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1i4l9lq8a9ypzzhll7g1gr3v0rk5if6i-dipc-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dipc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dipc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dipc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dipc
