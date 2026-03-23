From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 146.0.7680.153 -> 146.0.7680.164
Date: Mon, 23 Mar 2026 21:34:27 +0000
Message-ID: <502819.c4113841315@nixpkgs.nixlore.dev>
In-Reply-To: <502819@nixpkgs.nixlore.dev>
References: <502819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502819#issuecomment-4113841315
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502819`
Commit: [`3e8cc8bd08ad8362bf03d6831f16aacf35794f00`](https://github.com/NixOS/nixpkgs/commit/3e8cc8bd08ad8362bf03d6831f16aacf35794f00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e8cc8bd08ad8362bf03d6831f16aacf35794f00..pull/502819/head))
Merge: [`75038e87619c56b9775644ee67ed8a463566e4fd`](https://github.com/NixOS/nixpkgs/commit/75038e87619c56b9775644ee67ed8a463566e4fd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23461084265

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3fzr2zy2q5ix1cvvp202pw2yfdrygjvq-google-chrome-146.0.7680.164 \
  /nix/store/nnf0yxjx3pz1ry777kpiyn9v89k0myfm-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502819-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p92ixzq2bljjrcr8zfh6a8mrgdxvv8km-google-chrome-146.0.7680.165 \
  /nix/store/m875ylnd3q23nhr9xam1idik6as99n2h-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502819-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lw97vn182ppnm861xjrmjmi3n4q16nx7-google-chrome-146.0.7680.165 \
  /nix/store/l3akm1kg1jl6znl9ph0kdpdxyv1a6s7y-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
