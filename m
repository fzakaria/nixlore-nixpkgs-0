From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: fix postInstall cleanup
Date: Wed, 18 Mar 2026 21:58:59 +0000
Message-ID: <500839.c4085818035@nixpkgs.nixlore.dev>
In-Reply-To: <500839@nixpkgs.nixlore.dev>
References: <500839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500839#issuecomment-4085818035
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500839`
Commit: [`f938115a48a233d4e5e6ad3a08c137ae45a64f84`](https://github.com/NixOS/nixpkgs/commit/f938115a48a233d4e5e6ad3a08c137ae45a64f84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f938115a48a233d4e5e6ad3a08c137ae45a64f84..pull/500839/head))
Merge: [`f5fa39261efbdf79c23bbb4a8033837128d9c12c`](https://github.com/NixOS/nixpkgs/commit/f5fa39261efbdf79c23bbb4a8033837128d9c12c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23268542249

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500839-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qmww1fb0jl0h2ad49ij3hr2d44qlz3xx-nh-unwrapped-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500839-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a9mk0d1l0dayj82m3zscn7xrp7gzi4fq-nh-unwrapped-4.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500839-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gbkfs2sv0ad145zrqy0hp1xd62j4jd1q-nh-unwrapped-4.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500839-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/71qkrxvm20nnfa8v5vwf2srchvhssjkx-nh-unwrapped-4.3.0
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
