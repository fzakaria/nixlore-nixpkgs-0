From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.18.0 -> 1.18.1
Date: Thu, 16 Apr 2026 22:13:31 +0000
Message-ID: <510714.c4263756335@nixpkgs.nixlore.dev>
In-Reply-To: <510714@nixpkgs.nixlore.dev>
References: <510714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510714#issuecomment-4263756335
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510714`
Commit: [`5b666e810ad5c300e77043934ae6db580ceac3dd`](https://github.com/NixOS/nixpkgs/commit/5b666e810ad5c300e77043934ae6db580ceac3dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b666e810ad5c300e77043934ae6db580ceac3dd..pull/510714/head))
Merge: [`466710a15d8fa2e2ad82d4be46f5f51618bcb418`](https://github.com/NixOS/nixpkgs/commit/466710a15d8fa2e2ad82d4be46f5f51618bcb418)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24535791603

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/234kaky7cq88npdwy2p828jkgvqqg2b5-cargo-binstall-1.18.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510714-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m7cvzrl7njhacm4vn2pddp9wndnsplv3-cargo-binstall-1.18.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510714-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/idkzspy87s5myn075zg0ysp93vriq7h5-cargo-binstall-1.18.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510714-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sc07a1kxg01jmwy1xn86ylfi1w070323-cargo-binstall-1.18.1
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
