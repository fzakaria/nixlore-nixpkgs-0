From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] perlPackages.SessionToken: fix build with gcc15
Date: Mon, 25 May 2026 02:29:40 +0000
Message-ID: <523831.c4531065867@nixpkgs.nixlore.dev>
In-Reply-To: <523831@nixpkgs.nixlore.dev>
References: <523831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523831#issuecomment-4531065867
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523831`
Commit: [`94a342c366043175bb6aa8386d5f70a587503b45`](https://github.com/NixOS/nixpkgs/commit/94a342c366043175bb6aa8386d5f70a587503b45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94a342c366043175bb6aa8386d5f70a587503b45..pull/523831/head))
Merge: [`79c61985b925057a4f0e067f3e829a07bfefd3cc`](https://github.com/NixOS/nixpkgs/commit/79c61985b925057a4f0e067f3e829a07bfefd3cc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379947550

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523831-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k6j5dm9x13lvjivdk37sb61s43hsjh9d-perl5.42.0-Session-Token-1.503 \
  /nix/store/2bmrmrldlpasll3wd68s54iap19c0w7g-perl5.42.0-Session-Token-1.503-devdoc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523831-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xy0ycdm432r7zvcc99fq643mrx2jwarq-perl5.42.0-Session-Token-1.503 \
  /nix/store/ckviiwsiccxynf12fh9gzdi3si25c73z-perl5.42.0-Session-Token-1.503-devdoc
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523831-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x9fb85f2f6bl2wn8hryf1cc4x8j05zfp-perl5.42.0-Session-Token-1.503 \
  /nix/store/pwv6dcljdpj3b1z8p4c48gf2pd29g37m-perl5.42.0-Session-Token-1.503-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523831-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3j2glvpgwfjjw46cdhiplv3186kfbshi-perl5.42.0-Session-Token-1.503 \
  /nix/store/iyi751sh4d6ld6hs7nwqyyp5yipiq9ck-perl5.42.0-Session-Token-1.503-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perlPackages.SessionToken (perl5Packages.SessionToken)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perlPackages.SessionToken (perl5Packages.SessionToken)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perlPackages.SessionToken (perl5Packages.SessionToken)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perlPackages.SessionToken (perl5Packages.SessionToken)
