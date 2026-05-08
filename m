From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripsecrets: add nix-update-script
Date: Fri, 08 May 2026 15:57:07 +0000
Message-ID: <513037.c4407830892@nixpkgs.nixlore.dev>
In-Reply-To: <513037@nixpkgs.nixlore.dev>
References: <513037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513037#issuecomment-4407830892
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513037`
Commit: [`1e10d06fb79b7d2e95e10a2fb7378da10a19de78`](https://github.com/NixOS/nixpkgs/commit/1e10d06fb79b7d2e95e10a2fb7378da10a19de78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e10d06fb79b7d2e95e10a2fb7378da10a19de78..pull/513037/head))
Merge: [`1dafc332396d6cf6d7f21f1e1a94fbfcfac04a96`](https://github.com/NixOS/nixpkgs/commit/1dafc332396d6cf6d7f21f1e1a94fbfcfac04a96)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25564933245

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513037-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gc8bqdz6xfcc52x63r7zqagiqvipw9mg-ripsecrets-0.1.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513037-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/iwx429svn6d77n80mna2k83gqmsvcs16-ripsecrets-0.1.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513037-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kaa24x2pb1wmw25kfwz7c53immbzma70-ripsecrets-0.1.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513037-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/frvn9bdlc4wn5zxj2dn2pl9xhwk7px52-ripsecrets-0.1.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ripsecrets

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ripsecrets

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ripsecrets

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ripsecrets
