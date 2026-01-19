From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.16.6 -> 1.16.7
Date: Mon, 19 Jan 2026 19:13:14 +0000
Message-ID: <481726.c3769761402@nixpkgs.nixlore.dev>
In-Reply-To: <481726@nixpkgs.nixlore.dev>
References: <481726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481726#issuecomment-3769761402
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481726`
Commit: [`369904393c7dafc1c22945e58ba89979e4f9c188`](https://github.com/NixOS/nixpkgs/commit/369904393c7dafc1c22945e58ba89979e4f9c188) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/369904393c7dafc1c22945e58ba89979e4f9c188..pull/481726/head))
Merge: [`b54a3a1a87367a3fbddab649d974528f8dccf3d2`](https://github.com/NixOS/nixpkgs/commit/b54a3a1a87367a3fbddab649d974528f8dccf3d2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21148278330

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481726-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ldav6b8qpanb2znnzfg4iwm3dz9b9pkx-cargo-binstall-1.16.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481726-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vi273jnl2r55r110595daxp3pci026jd-cargo-binstall-1.16.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481726-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sdxbcqpp3r9zm4xhskf76rx8wwdffjjv-cargo-binstall-1.16.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481726-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/raf4kw36a8iskxnzm3qps715p7aap0fn-cargo-binstall-1.16.7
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
