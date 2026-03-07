From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmp: regenerate lockfile
Date: Sat, 07 Mar 2026 20:45:13 +0000
Message-ID: <497689.c4017310098@nixpkgs.nixlore.dev>
In-Reply-To: <497689@nixpkgs.nixlore.dev>
References: <497689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497689#issuecomment-4017310098
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497689`
Commit: [`988b823130b460fead7313428b3c507cc10782cd`](https://github.com/NixOS/nixpkgs/commit/988b823130b460fead7313428b3c507cc10782cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/988b823130b460fead7313428b3c507cc10782cd..pull/497689/head))
Merge: [`3c629d16666241cf950061c4bd8afa38d3dd01ca`](https://github.com/NixOS/nixpkgs/commit/3c629d16666241cf950061c4bd8afa38d3dd01ca)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22806800082

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497689-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/331bkc6qbhjl1dr5979hj8fv9ki0mxgc-cbmp-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497689-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4yfhvs33gxfj53cps2mdbirc6s2wgng3-cbmp-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497689-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b9c2cyjgh1hfj742xhr1ax8pkjbw7vq5-cbmp-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497689-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m9n0hxh5cy1xw21pc9zgnd7q5w7cpad0-cbmp-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cbmp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cbmp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cbmp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cbmp
