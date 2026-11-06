From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.stella: 0-unstable-2026-10-24 -> 0-unstable-2026-11-04
Date: Fri, 06 Nov 2026 01:45:22 +0000
Message-ID: <583623.c6674607107@nixpkgs.nixlore.dev>
In-Reply-To: <583623@nixpkgs.nixlore.dev>
References: <583623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583623#issuecomment-6674607107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583623`
Commit: [`34b44887b2196b483bd5ad089433a16761bf5f51`](https://github.com/NixOS/nixpkgs/commit/34b44887b2196b483bd5ad089433a16761bf5f51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34b44887b2196b483bd5ad089433a16761bf5f51..pull/583623/head))
Merge: [`312504292df65099a01fec2141586d1ee4dd0cd6`](https://github.com/NixOS/nixpkgs/commit/312504292df65099a01fec2141586d1ee4dd0cd6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141460192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0np671ik8vija9ma5ii24vm866wm74k2-libretro-stella-0-unstable-2026-11-04 \
  /nix/store/kx5a4fac2nb9dg56l1xaiqw39pc1iq42-retroarch-with-cores-1.22.2 \
  /nix/store/5541n7nlx0hnm10jsznddkdlrbkb1hhs-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrxjq93jgv1kwz5ls7f1jsnp9dvmnyai-retroarch-with-cores-1.22.2 \
  /nix/store/9kqm4jyh4b7r70fxxiyjrlc18f382n80-libretro-stella-0-unstable-2026-11-04 \
  /nix/store/q2hbxlcy1f1s5h993gifk20smyk0ppqs-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full
