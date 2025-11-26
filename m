From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] licensed: 5.0.0 -> 5.0.4, regenerate lockfiles
Date: Wed, 26 Nov 2025 20:22:02 +0000
Message-ID: <465353.c3583089121@nixpkgs.nixlore.dev>
In-Reply-To: <465353@nixpkgs.nixlore.dev>
References: <465353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465353#issuecomment-3583089121
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465353`
Commit: [`7508fb3ec068c538079042df26355f8f6adbff5c`](https://github.com/NixOS/nixpkgs/commit/7508fb3ec068c538079042df26355f8f6adbff5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7508fb3ec068c538079042df26355f8f6adbff5c..pull/465353/head))
Merge: [`da798dbcc8e9a0a73778d89bb5070a79bbb24d69`](https://github.com/NixOS/nixpkgs/commit/da798dbcc8e9a0a73778d89bb5070a79bbb24d69)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19716300227

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9hn48a7zc8hmgijz4k9s40vwcj8zf1l5-licensed-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7dr3n8qn1dnq86j9ir1rmbhf02hlr09f-licensed-5.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
