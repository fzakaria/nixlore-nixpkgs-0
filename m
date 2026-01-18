From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scooter: 0.8.4 -> 0.8.5
Date: Sun, 18 Jan 2026 18:14:50 +0000
Message-ID: <480853.c3765565842@nixpkgs.nixlore.dev>
In-Reply-To: <480853@nixpkgs.nixlore.dev>
References: <480853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480853#issuecomment-3765565842
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480853`
Commit: [`e34c6d8a14eec4b104cecc519f7f8afeb73c29b0`](https://github.com/NixOS/nixpkgs/commit/e34c6d8a14eec4b104cecc519f7f8afeb73c29b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e34c6d8a14eec4b104cecc519f7f8afeb73c29b0..pull/480853/head))
Merge: [`3b410ef2e6ff18020d16b718499502156e3b3068`](https://github.com/NixOS/nixpkgs/commit/3b410ef2e6ff18020d16b718499502156e3b3068)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21116213204

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480853-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4hifq0kg4vqshk6afsav79w13fzq79sk-scooter-0.8.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480853-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j3gs5kbchv2r6zdli8msy6d256wmbkrc-scooter-0.8.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480853-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4wsm7gabdp6v0p0zgzm73cnk5kjfcl01-scooter-0.8.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480853-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qhi31gsga33sxfjmfhhzvdmapb9mwwby-scooter-0.8.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scooter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scooter

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- scooter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- scooter
