From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-saturn: 0-unstable-2026-09-26 -> 0-unstable-2026-10-21
Date: Tue, 20 Oct 2026 10:28:22 +0000
Message-ID: <573889.c6288854041@nixpkgs.nixlore.dev>
In-Reply-To: <573889@nixpkgs.nixlore.dev>
References: <573889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573889#issuecomment-6288854041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573889`
Commit: [`cab6e92acb99d6e5d29c84bc345ca4064bcefcf6`](https://github.com/NixOS/nixpkgs/commit/cab6e92acb99d6e5d29c84bc345ca4064bcefcf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cab6e92acb99d6e5d29c84bc345ca4064bcefcf6..pull/573889/head))
Merge: [`96ee05611e296ba4921fcc8b55d3f8bfbc21cfc2`](https://github.com/NixOS/nixpkgs/commit/96ee05611e296ba4921fcc8b55d3f8bfbc21cfc2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39402675574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnrcfy2ppn5wqhgp7pyvxxmiavb15k56-retroarch-with-cores-1.22.2 \
  /nix/store/v948z3ni2nz8l1qv21y8i6574dx1y0mw-libretro-mednafen-saturn-0-unstable-2026-10-12 \
  /nix/store/0v1x15zyxagd6xm3ryjnlzya1xzicca5-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iz52lv72cqz1r0k2rq2bsw2wjklzckz1-retroarch-with-cores-1.22.2 \
  /nix/store/7ipxdaychkgsfk2cfk60zh3jkzyf89ay-retroarch-with-cores-1.22.2 \
  /nix/store/r7ylj7gwki863n2fcnzw1cjk5vqi3yn4-libretro-mednafen-saturn-0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-saturn
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-saturn
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
