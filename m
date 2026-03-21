From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] rgx: init at 0.7.0
Date: Sat, 21 Mar 2026 15:28:51 +0000
Message-ID: <501880.c4103566725@nixpkgs.nixlore.dev>
In-Reply-To: <501880@nixpkgs.nixlore.dev>
References: <501880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501880#issuecomment-4103566725
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501880`
Commit: [`026bbd916e7056ec473c20215c323c2eb53d47d5`](https://github.com/NixOS/nixpkgs/commit/026bbd916e7056ec473c20215c323c2eb53d47d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/026bbd916e7056ec473c20215c323c2eb53d47d5..pull/501880/head))
Merge: [`82bd3d64950bbf9da9f41f9929c3c575ce0b73c2`](https://github.com/NixOS/nixpkgs/commit/82bd3d64950bbf9da9f41f9929c3c575ce0b73c2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23382576076

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rzmgr9622d1vpd13smrlzilv63q771b2-rgx-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bc60k4591xlpn1ir3spj2mlzswbppr9w-rgx-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501880-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h3pw365wynknafw5f0dp400f7m26k0s0-rgx-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501880-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wrkafimpc6rbzfrxy8l3y9hcrh886niz-rgx-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rgx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rgx

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rgx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rgx
