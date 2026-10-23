From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autograder: init at 0-unstable-2026-10-27
Date: Fri, 23 Oct 2026 21:48:35 +0000
Message-ID: <429520.c6375424088@nixpkgs.nixlore.dev>
In-Reply-To: <429520@nixpkgs.nixlore.dev>
References: <429520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429520#issuecomment-6375424088
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 429520`
Commit: [`3d01faaae7c70879abc7aebb0e9f9314c8d6058e`](https://github.com/NixOS/nixpkgs/commit/3d01faaae7c70879abc7aebb0e9f9314c8d6058e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d01faaae7c70879abc7aebb0e9f9314c8d6058e..pull/429520/head))
Merge: [`7063073982449552c1fc71eebc52b36dd2d05c49`](https://github.com/NixOS/nixpkgs/commit/7063073982449552c1fc71eebc52b36dd2d05c49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40028874535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qx5r05sc2pz9ilzinlw8pl8y5hzw3px-autograder-0-unstable-2026-08-02-dist \
  /nix/store/8n1zsk54kjpcgailaia5zspfzsx1qd94-autograder-0-unstable-2026-08-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahnyrm4kyri77n03c9ybcs8yqxaym4hj-autograder-0-unstable-2026-08-02-dist \
  /nix/store/j08x9dsl1a6varngn7s51krpyriwzrc6-autograder-0-unstable-2026-08-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlvrmw5wdsibz3lf1j9fc545c9mv5fcn-autograder-0-unstable-2026-08-02 \
  /nix/store/nwawxbpzb15py2mrglglfbch6vcnr5gz-autograder-0-unstable-2026-08-02-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autograder
