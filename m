From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] phpunit: 12.4.3 -> 12.5.8
Date: Tue, 21 Apr 2026 01:05:08 +0000
Message-ID: <511940.c4285242526@nixpkgs.nixlore.dev>
In-Reply-To: <511940@nixpkgs.nixlore.dev>
References: <511940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511940#issuecomment-4285242526
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511940`
Commit: [`ffd48eed5a8c8821cbd2621ba6d529919be79bf5`](https://github.com/NixOS/nixpkgs/commit/ffd48eed5a8c8821cbd2621ba6d529919be79bf5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffd48eed5a8c8821cbd2621ba6d529919be79bf5..pull/511940/head))
Merge: [`7fd836aa169437f502e5de54dc116801eeee2a86`](https://github.com/NixOS/nixpkgs/commit/7fd836aa169437f502e5de54dc116801eeee2a86)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24698410096

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511940-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zk5crw2q4pmlg768l9c0m4q00wd9nhrj-phpunit-12.5.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511940-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pdlrzrvsbhjzhpnw5vsdpfz72p29f0qy-phpunit-12.5.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511940-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5884ksyfz1x4j0lcigg1sp3vfn2c8cwm-phpunit-12.5.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511940-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/23ryy6czdfs71gj32yrv95nmx4krbkqx-phpunit-12.5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- phpunit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- phpunit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- phpunit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- phpunit
