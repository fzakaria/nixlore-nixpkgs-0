From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix build on Darwin
Date: Sat, 20 Dec 2025 15:18:45 +0000
Message-ID: <472722.c3677893982@nixpkgs.nixlore.dev>
In-Reply-To: <472722@nixpkgs.nixlore.dev>
References: <472722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472722#issuecomment-3677893982
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472722`
Commit: [`a3bed3f4937397527b5af2b4955b27899f66f588`](https://github.com/NixOS/nixpkgs/commit/a3bed3f4937397527b5af2b4955b27899f66f588) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3bed3f4937397527b5af2b4955b27899f66f588..pull/472722/head))
Merge: [`c8685dae2a4b7de6547e762523b93662b42b163a`](https://github.com/NixOS/nixpkgs/commit/c8685dae2a4b7de6547e762523b93662b42b163a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20395978250

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472722-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3vc6fsvd7ci04c3nzmnfb2hybipj0hih-darktable-5.2.1 \
  /nix/store/61cf2702xiywdiz2yan6lvkjdm8n3ry6-photoprism-251130-b3068414c
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472722-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wlhn7ms784r636pbjskr8vcy03rv5zz0-darktable-5.2.1 \
  /nix/store/6iyf5mm47imk8gzkkxw82cffmslqsqrg-photoprism-251130-b3068414c
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472722-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fiqi2f9hsg24rwirjv2b5blg7vl9sjrh-darktable-5.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472722-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r3cdx5c3d1lw6xbszh4x0wacia8rvxmf-darktable-5.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- darktable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- darktable
