From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: 1.16.1 -> 1.16.5
Date: Sat, 07 Mar 2026 20:15:41 +0000
Message-ID: <494083.c4017263452@nixpkgs.nixlore.dev>
In-Reply-To: <494083@nixpkgs.nixlore.dev>
References: <494083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494083#issuecomment-4017263452
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494083`
Commit: [`5f31ca7ca1ff9b3c1453c2d9bc80572329cb0242`](https://github.com/NixOS/nixpkgs/commit/5f31ca7ca1ff9b3c1453c2d9bc80572329cb0242) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f31ca7ca1ff9b3c1453c2d9bc80572329cb0242..pull/494083/head))
Merge: [`0d0c1dfbc65b77c0f44d1033a076ecefa0c325c3`](https://github.com/NixOS/nixpkgs/commit/0d0c1dfbc65b77c0f44d1033a076ecefa0c325c3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22806315095

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494083-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5av39958xvdsgn62swn8a4zd4082lgim-intelephense-1.16.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494083-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cpsikkh06vcxqbzx0z5y2p83nljvjygs-intelephense-1.16.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494083-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g9zhy9qh6xpi4d8wrcnh6crxcilb2pxq-intelephense-1.16.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494083-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8q62hfbcdibw7jw5sgabi8vbr9r8749k-intelephense-1.16.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- intelephense
