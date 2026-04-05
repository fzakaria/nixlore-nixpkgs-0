From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr-sdrplay: add darwin support
Date: Sun, 05 Apr 2026 03:44:49 +0000
Message-ID: <446040.c4188206309@nixpkgs.nixlore.dev>
In-Reply-To: <446040@nixpkgs.nixlore.dev>
References: <446040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446040#issuecomment-4188206309
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446040`
Commit: [`e2db5663aeda2bd61af8383181db1ca4359493ec`](https://github.com/NixOS/nixpkgs/commit/e2db5663aeda2bd61af8383181db1ca4359493ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2db5663aeda2bd61af8383181db1ca4359493ec..pull/446040/head))
Merge: [`6a415ea3497071111b525f509c9b4dad8a8703b3`](https://github.com/NixOS/nixpkgs/commit/6a415ea3497071111b525f509c9b4dad8a8703b3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23993566238

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446040-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i6v25k8c388xd43in28ili0pzfkgq14z-soapysdr-sdrplay3-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446040-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w78l3j2ndgf84lw91i6qaxkac8wx0sfh-soapysdr-sdrplay3-0.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446040-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lzjs9n1npq3x2br4naq4z3vv4xj6fsws-soapysdr-sdrplay3-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446040-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2vlhdkryg12rivk8z79ilr83jlz0pv9k-soapysdr-sdrplay3-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soapysdrplay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- soapysdrplay

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- soapysdrplay

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- soapysdrplay
