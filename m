From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typeshare: add nix-update-script
Date: Fri, 08 May 2026 15:59:45 +0000
Message-ID: <513124.c4407846531@nixpkgs.nixlore.dev>
In-Reply-To: <513124@nixpkgs.nixlore.dev>
References: <513124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513124#issuecomment-4407846531
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513124`
Commit: [`e206eef5b626310d0cd0299550123edec17026e7`](https://github.com/NixOS/nixpkgs/commit/e206eef5b626310d0cd0299550123edec17026e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e206eef5b626310d0cd0299550123edec17026e7..pull/513124/head))
Merge: [`fc5f0a0b233a307079a4f15bdaf0b3be357ed383`](https://github.com/NixOS/nixpkgs/commit/fc5f0a0b233a307079a4f15bdaf0b3be357ed383)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25564962033

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513124-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4bz9s7g7301807hpsazh8q0zk1kli7y3-typeshare-1.13.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513124-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g7vkq8jwbq169vdml537jpiv97bzcfaq-typeshare-1.13.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513124-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jffyif3dq3agz3gd11z8n3xxkg4s1d6a-typeshare-1.13.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513124-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kg7mkd8szivi7cwxfp7fkbgpznypd1xd-typeshare-1.13.4
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- typeshare

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- typeshare

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- typeshare

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- typeshare
