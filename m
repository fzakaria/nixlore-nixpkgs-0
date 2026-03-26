From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: move OCTAVE_HISTFILE into env
Date: Thu, 26 Mar 2026 22:25:10 +0000
Message-ID: <502541.c4138722981@nixpkgs.nixlore.dev>
In-Reply-To: <502541@nixpkgs.nixlore.dev>
References: <502541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502541#issuecomment-4138722981
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502541`
Commit: [`ee82e39ea2aa6e11f2fd086714023bff9063f58c`](https://github.com/NixOS/nixpkgs/commit/ee82e39ea2aa6e11f2fd086714023bff9063f58c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee82e39ea2aa6e11f2fd086714023bff9063f58c..pull/502541/head))
Merge: [`6423e5d9c1b78edf12dfa60c99ea86a3203db193`](https://github.com/NixOS/nixpkgs/commit/6423e5d9c1b78edf12dfa60c99ea86a3203db193)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23620786088

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502541-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3c769pjfv7nz0c95rmwbnnk8sj2l2my9-octave-11.1.0-image-2.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502541-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6jzvrhgjzz6f0fw55mqnxbwsvy269z0n-octave-11.1.0-image-2.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502541-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3mva579d21lp72ddm41xldcgdg9hn6d8-octave-11.1.0-image-2.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502541-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d09zqfpq6my1c3cx6c6q2ly9y0b40v97-octave-11.1.0-image-2.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- octavePackages.image

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- octavePackages.image

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- octavePackages.image

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- octavePackages.image
