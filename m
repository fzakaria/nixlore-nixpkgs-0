From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.26 -> 0.1.27
Date: Sun, 28 Dec 2025 01:10:34 +0000
Message-ID: <474673.c3694348876@nixpkgs.nixlore.dev>
In-Reply-To: <474673@nixpkgs.nixlore.dev>
References: <474673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474673#issuecomment-3694348876
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474673`
Commit: [`9706187f4ccfdeabbb3d428c5b6bb6945d8c879a`](https://github.com/NixOS/nixpkgs/commit/9706187f4ccfdeabbb3d428c5b6bb6945d8c879a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9706187f4ccfdeabbb3d428c5b6bb6945d8c879a..pull/474673/head))
Merge: [`d7d98fd783f0c6255c1e0c9275efac26e4ccf640`](https://github.com/NixOS/nixpkgs/commit/d7d98fd783f0c6255c1e0c9275efac26e4ccf640)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20546628647

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474673-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9rvm61d65l19cyd8nw3x81rlsyxmnplm-fh-0.1.27
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474673-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2fpkmzfy5s2mcs6fg4n9lxkrc3an9gh6-fh-0.1.27
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474673-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zbpz6qy48hk7jdbfdl4zhkwpfk0blgzb-fh-0.1.27
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474673-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dac7nsxri6g6hhbc9aijglhh725l0xkg-fh-0.1.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fh

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- fh

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- fh
