From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2026.11.15 -> 2026.12.06
Date: Mon, 30 Nov 2026 19:52:44 +0000
Message-ID: <595729.c7290070608@nixpkgs.nixlore.dev>
In-Reply-To: <595729@nixpkgs.nixlore.dev>
References: <595729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595729#issuecomment-7290070608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130195244.n51ZhhUjB7ZJybeixklaGQUBnIgeL8CAI4MaeDOujTc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595729`
Commit: [`7442a4f8026dea97f960e63d607b9ba8910cdb01`](https://github.com/NixOS/nixpkgs/commit/7442a4f8026dea97f960e63d607b9ba8910cdb01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7442a4f8026dea97f960e63d607b9ba8910cdb01..pull/595729/head))
Merge: [`3da599216d886dceeaabd55b4ef8b3730ee7428e`](https://github.com/NixOS/nixpkgs/commit/3da599216d886dceeaabd55b4ef8b3730ee7428e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46496663544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85f97gr7yhv8ma38n75sl84bvhv9xksp-ocaml5.4.1-fstar-2026.11.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fstar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fstar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fstar
