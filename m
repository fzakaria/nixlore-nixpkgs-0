From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.17.4 -> 1.17.5
Date: Fri, 13 Feb 2026 23:21:12 +0000
Message-ID: <490248.c3900058762@nixpkgs.nixlore.dev>
In-Reply-To: <490248@nixpkgs.nixlore.dev>
References: <490248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490248#issuecomment-3900058762
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490248`
Commit: [`dc9af23650d7526a1c62fbea654bf4ae66758305`](https://github.com/NixOS/nixpkgs/commit/dc9af23650d7526a1c62fbea654bf4ae66758305) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc9af23650d7526a1c62fbea654bf4ae66758305..pull/490248/head))
Merge: [`6942555261b8df13a8846af3c9050cd2630a0aa4`](https://github.com/NixOS/nixpkgs/commit/6942555261b8df13a8846af3c9050cd2630a0aa4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22005625618

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490248-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yqbz1h3hnyqigbz2wa6v6f0ks7aj6pkq-cargo-binstall-1.17.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490248-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/brvgc33kjiylgxnlp5kzshk921z7a4da-cargo-binstall-1.17.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490248-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dcs9rm0lmlk1nbrvyhql4mlc9n1f107k-cargo-binstall-1.17.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490248-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pvyffkndbfai2cr426rkm8lg33kr0k8c-cargo-binstall-1.17.5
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
