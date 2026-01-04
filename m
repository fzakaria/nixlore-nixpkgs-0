From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-codspeed: 3.0.5 -> 4.2.0, modernize, adopt
Date: Sun, 04 Jan 2026 15:10:40 +0000
Message-ID: <476212.c3708167914@nixpkgs.nixlore.dev>
In-Reply-To: <476212@nixpkgs.nixlore.dev>
References: <476212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476212#issuecomment-3708167914
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476212`
Commit: [`c60734ac00a5b8f14c4fe7d0c86d1206f31aae15`](https://github.com/NixOS/nixpkgs/commit/c60734ac00a5b8f14c4fe7d0c86d1206f31aae15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c60734ac00a5b8f14c4fe7d0c86d1206f31aae15..pull/476212/head))
Merge: [`966cb45e99494f2197c29bb200a763f59da7a087`](https://github.com/NixOS/nixpkgs/commit/966cb45e99494f2197c29bb200a763f59da7a087)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20694795311

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476212-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w59swxjgk00qg992cnz76k6ckbj16vx2-cargo-codspeed-4.2.0 \
  /nix/store/cv8c25557hmp109ajib1hhc3q4hhjaf1-nixpkgs-manual
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476212-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1pvrmyr3kriil0yba0isfphpb13rh9d4-cargo-codspeed-4.2.0 \
  /nix/store/4plqn9rbw332hqbn0rcsbkib6yarj5l5-nixpkgs-manual
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476212-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f7h5nfaqh22jhav7rjkwlbsmvc7g5hi9-cargo-codspeed-4.2.0 \
  /nix/store/kph6fd4qkw61mrc1z02abffyy21d9bs7-nixpkgs-manual
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476212-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8pqpzb8gzwffqw2s0hkwn1sdm59ha10x-cargo-codspeed-4.2.0 \
  /nix/store/clh16nh3qjchnnl7s5a290182qn060n1-nixpkgs-manual
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- cargo-codspeed
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- cargo-codspeed
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cargo-codspeed
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cargo-codspeed
- nixpkgs-manual
