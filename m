From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mini-httpd: fix build with boost 1.89
Date: Mon, 25 May 2026 02:25:31 +0000
Message-ID: <523832.c4531054054@nixpkgs.nixlore.dev>
In-Reply-To: <523832@nixpkgs.nixlore.dev>
References: <523832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523832#issuecomment-4531054054
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523832`
Commit: [`3f913b77efd4d4c74e33898319f74c61560e7280`](https://github.com/NixOS/nixpkgs/commit/3f913b77efd4d4c74e33898319f74c61560e7280) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f913b77efd4d4c74e33898319f74c61560e7280..pull/523832/head))
Merge: [`a0eae440fb6218cc1f852a0b9b27d30669fc1a2f`](https://github.com/NixOS/nixpkgs/commit/a0eae440fb6218cc1f852a0b9b27d30669fc1a2f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379920215

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523832-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mrihf4510cvkwl44ay75j5ia305wlqjc-mini-httpd-1.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523832-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zk0m17yx9ybrbpqlvzzn5nx8nfnidv3k-mini-httpd-1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mini-httpd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mini-httpd
