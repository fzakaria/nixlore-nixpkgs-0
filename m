From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] brave: 1.89.132 -> 1.89.137
Date: Sun, 19 Apr 2026 15:04:38 +0000
Message-ID: <511408.c4276176319@nixpkgs.nixlore.dev>
In-Reply-To: <511408@nixpkgs.nixlore.dev>
References: <511408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511408#issuecomment-4276176319
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511408`
Commit: [`2a1cf130b439bd38be260842b03bb292b29a6ca9`](https://github.com/NixOS/nixpkgs/commit/2a1cf130b439bd38be260842b03bb292b29a6ca9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a1cf130b439bd38be260842b03bb292b29a6ca9..pull/511408/head))
Merge: [`ad51eef038a96b530bf96655139ccb999dd60424`](https://github.com/NixOS/nixpkgs/commit/ad51eef038a96b530bf96655139ccb999dd60424)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24631979797

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511408-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wyb3gd4ydsjpi181r5dm29pxxp2n0npq-brave-1.89.137
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511408-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a13rdvabg26mdsdmc0gjzrrc2mxgximx-brave-1.89.137
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511408-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1cl1mq7w0kfc2lsw6w4p9rqfjb5sq8q6-brave-1.89.137
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511408-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8mfg86pdn32jgzw8hm1ng420vdzdnvwi-brave-1.89.137
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- brave
