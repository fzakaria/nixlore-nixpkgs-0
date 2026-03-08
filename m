From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.17.6 -> 1.17.7
Date: Sun, 08 Mar 2026 14:29:51 +0000
Message-ID: <497907.c4019147053@nixpkgs.nixlore.dev>
In-Reply-To: <497907@nixpkgs.nixlore.dev>
References: <497907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497907#issuecomment-4019147053
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497907`
Commit: [`cba5b4bd84db90b544d1eee1a747e1e311f64504`](https://github.com/NixOS/nixpkgs/commit/cba5b4bd84db90b544d1eee1a747e1e311f64504) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cba5b4bd84db90b544d1eee1a747e1e311f64504..pull/497907/head))
Merge: [`ef881d58cc7da176e0dc53f8ae30155353b4cd41`](https://github.com/NixOS/nixpkgs/commit/ef881d58cc7da176e0dc53f8ae30155353b4cd41)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22822650951

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497907-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2an5rxx7pjzxbzzxj42qvv0cwp63dzzl-cargo-binstall-1.17.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497907-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p5aapv53kywc7p2mdk9sfx6wa7agn9mm-cargo-binstall-1.17.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497907-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8ngmbsqwfnrmi62n5nnpp1dykw6c4mv2-cargo-binstall-1.17.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497907-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7mfgy28ifqdxhdwrgrya162flg101h3m-cargo-binstall-1.17.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall
