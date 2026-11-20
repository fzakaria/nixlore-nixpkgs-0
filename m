From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sort: 2.1.4 -> 2.1.5
Date: Fri, 20 Nov 2026 21:53:38 +0000
Message-ID: <590667.c7051519775@nixpkgs.nixlore.dev>
In-Reply-To: <590667@nixpkgs.nixlore.dev>
References: <590667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590667#issuecomment-7051519775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590667`
Commit: [`2d081a1c7a1d1499f1ea54cb47953a365c5ae348`](https://github.com/NixOS/nixpkgs/commit/2d081a1c7a1d1499f1ea54cb47953a365c5ae348) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d081a1c7a1d1499f1ea54cb47953a365c5ae348..pull/590667/head))
Merge: [`973f6809958f276009b9ab86ae8781b90048c2a3`](https://github.com/NixOS/nixpkgs/commit/973f6809958f276009b9ab86ae8781b90048c2a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44823320584/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41zmlw43r9fmbhxan9qxg20qyx85kz25-cargo-sort-2.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngrwndpfa603mv9l17yv4gcdr4w1dblj-cargo-sort-2.1.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfi7awqjfljfk04vcq34b8j16zz9n5x8-cargo-sort-2.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-sort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-sort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-sort
