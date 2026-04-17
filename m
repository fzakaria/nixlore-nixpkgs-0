From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: 4.3.0 -> 4.3.1
Date: Fri, 17 Apr 2026 21:23:27 +0000
Message-ID: <511007.c4271386394@nixpkgs.nixlore.dev>
In-Reply-To: <511007@nixpkgs.nixlore.dev>
References: <511007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511007#issuecomment-4271386394
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511007`
Commit: [`fb67d50dca441bb00b5588be490dd72b937ae344`](https://github.com/NixOS/nixpkgs/commit/fb67d50dca441bb00b5588be490dd72b937ae344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb67d50dca441bb00b5588be490dd72b937ae344..pull/511007/head))
Merge: [`c5db580db5997980eb7df37d39fb97f1052b6de1`](https://github.com/NixOS/nixpkgs/commit/c5db580db5997980eb7df37d39fb97f1052b6de1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24586541272

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jcq26p44i1kjdm3awwkk2a29bdkp0f43-nh-unwrapped-4.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d1plxqnkjr4s9yi4l41c675x13cx63yh-nh-unwrapped-4.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511007-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ncr14rasgih3fzkyzl43n25zjkv7b3yl-nh-unwrapped-4.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511007-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d0p7fd6jbmspgx2fygfk7za0kdnhhq5v-nh-unwrapped-4.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nh-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nh-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh-unwrapped
