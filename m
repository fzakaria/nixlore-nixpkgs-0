From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pgbouncer: 1.24.1 -> 1.25.1
Date: Sat, 27 Dec 2025 21:15:51 +0000
Message-ID: <474581.c3694230003@nixpkgs.nixlore.dev>
In-Reply-To: <474581@nixpkgs.nixlore.dev>
References: <474581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474581#issuecomment-3694230003
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474581`
Commit: [`8ee8927412df7d902fa3938711b7dd2070c65db8`](https://github.com/NixOS/nixpkgs/commit/8ee8927412df7d902fa3938711b7dd2070c65db8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ee8927412df7d902fa3938711b7dd2070c65db8..pull/474581/head))
Merge: [`6c932432ac08072d550a714222118b1a462cc21e`](https://github.com/NixOS/nixpkgs/commit/6c932432ac08072d550a714222118b1a462cc21e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20544380575

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474581-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ydvr3dgb1jggkgz55wqgbibc89bfzw24-pgbouncer-1.25.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474581-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/86cia69sdj9mxbb3k0h819dvwym77bcw-pgbouncer-1.25.1
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pgbouncer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pgbouncer
