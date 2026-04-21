From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] wavelog: 2.1.2 -> 2.4
Date: Tue, 21 Apr 2026 00:17:50 +0000
Message-ID: <511912.c4285083860@nixpkgs.nixlore.dev>
In-Reply-To: <511912@nixpkgs.nixlore.dev>
References: <511912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511912#issuecomment-4285083860
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511912](https://github.com/NixOS/nixpkgs/pull/511912)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511912`
Commit: [`8fbd6d366530639cd4c147ef1cc7a708d9df7ba0`](https://github.com/NixOS/nixpkgs/commit/8fbd6d366530639cd4c147ef1cc7a708d9df7ba0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fbd6d366530639cd4c147ef1cc7a708d9df7ba0..pull/511912/head))
Merge: [`f3d5bc6eb59c373ee2a787da46432427f6fd4b81`](https://github.com/NixOS/nixpkgs/commit/f3d5bc6eb59c373ee2a787da46432427f6fd4b81)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24695846819

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511912-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m1vvl5igsm0kga67gqwanxwnjks3x2fg-wavelog-2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511912-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vj8jjdrhfx7cm479jwy587zg5lai4l97-wavelog-2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511912-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dn10w570bbkfq4dg6b08fxx1frcr5cch-wavelog-2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511912-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mqf9xbxdfnd0jadvlv281r8rdwac5gnd-wavelog-2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wavelog
