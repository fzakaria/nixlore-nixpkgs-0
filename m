From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [25.11] wrangler: 4.51.0 -> 4.61.1
Date: Sun, 01 Feb 2026 20:06:59 +0000
Message-ID: <484964.c3831889120@nixpkgs.nixlore.dev>
In-Reply-To: <484964@nixpkgs.nixlore.dev>
References: <484964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484964#issuecomment-3831889120
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484964`
Commit: [`1db75b9100ca02b9eed21a8224db2e9d969f2cc2`](https://github.com/NixOS/nixpkgs/commit/1db75b9100ca02b9eed21a8224db2e9d969f2cc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1db75b9100ca02b9eed21a8224db2e9d969f2cc2..pull/484964/head))
Merge: [`780e5bcba60037af2ad0a2d3410a4f0fc37ef5f7`](https://github.com/NixOS/nixpkgs/commit/780e5bcba60037af2ad0a2d3410a4f0fc37ef5f7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568242988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484964-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/75b41xn7xpww4d34bbjdk205ffj7g29z-wrangler-4.61.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484964-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mgcbk26j9lfyxg1xyrxa67v8snr59k0r-wrangler-4.61.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484964-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hixgvqc91m22ky64r7i3kmsysf02vnf8-wrangler-4.61.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484964-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5f4k92xmazz262syn0pfrmbylxv219m4-wrangler-4.61.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wrangler
