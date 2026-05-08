From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtle-build: add nix-update-script
Date: Fri, 08 May 2026 16:06:57 +0000
Message-ID: <517644.c4407893847@nixpkgs.nixlore.dev>
In-Reply-To: <517644@nixpkgs.nixlore.dev>
References: <517644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517644#issuecomment-4407893847
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517644`
Commit: [`e58f166317c16a082434b199f9a1706fece3680b`](https://github.com/NixOS/nixpkgs/commit/e58f166317c16a082434b199f9a1706fece3680b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e58f166317c16a082434b199f9a1706fece3680b..pull/517644/head))
Merge: [`cb0910487f64505f4f1ab857b197a080aeca2133`](https://github.com/NixOS/nixpkgs/commit/cb0910487f64505f4f1ab857b197a080aeca2133)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25565158970

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517644-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z50sbf910hbj4gqvdm09qwm1klfmh0ff-turtle-build-0.4.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517644-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3wm5vrwx7nxgbdn4fgd8y0ang5rr8kcw-turtle-build-0.4.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517644-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zrhbfc7d9321j982ci26sbqzmnnz9vmd-turtle-build-0.4.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517644-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pc0w2jy0s2k3ic4dwf2zrdaklwiy03hp-turtle-build-0.4.9
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- turtle-build

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- turtle-build

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- turtle-build

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- turtle-build
