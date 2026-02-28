From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamripper: fix build
Date: Sat, 28 Feb 2026 17:31:46 +0000
Message-ID: <494133.c3977468976@nixpkgs.nixlore.dev>
In-Reply-To: <494133@nixpkgs.nixlore.dev>
References: <494133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494133#issuecomment-3977468976
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494133`
Commit: [`27ec8af75f7144595e1bcbd23ef6a9c8464ef08c`](https://github.com/NixOS/nixpkgs/commit/27ec8af75f7144595e1bcbd23ef6a9c8464ef08c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27ec8af75f7144595e1bcbd23ef6a9c8464ef08c..pull/494133/head))
Merge: [`d1d43a62be38188ffee6c748cc884e4365978110`](https://github.com/NixOS/nixpkgs/commit/d1d43a62be38188ffee6c748cc884e4365978110)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22525403667

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494133-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j20gdkpjxdicm09bmf7mhi1br0r23zi8-streamripper-1.64.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494133-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7vgi7yk3xq1kh42mnwif1zdg9h12cfr8-streamripper-1.64.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494133-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jxq4qw3d001a7rrxi578swmy7yaj5j9a-streamripper-1.64.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494133-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mxpsxazxxjmlzpim247bbpnpgsvf4vg1-streamripper-1.64.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- streamripper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- streamripper

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- streamripper

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- streamripper
