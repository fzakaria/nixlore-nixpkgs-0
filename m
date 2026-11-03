From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-forgit: 26.10.0 -> 26.11.0
Date: Tue, 03 Nov 2026 08:44:32 +0000
Message-ID: <581636.c6599194776@nixpkgs.nixlore.dev>
In-Reply-To: <581636@nixpkgs.nixlore.dev>
References: <581636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581636#issuecomment-6599194776
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581636`
Commit: [`5e50e47648aebe59fef54af52d146eeeab4232a5`](https://github.com/NixOS/nixpkgs/commit/5e50e47648aebe59fef54af52d146eeeab4232a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e50e47648aebe59fef54af52d146eeeab4232a5..pull/581636/head))
Merge: [`15e4800fdbf388026711ee20dafd90aa825384f4`](https://github.com/NixOS/nixpkgs/commit/15e4800fdbf388026711ee20dafd90aa825384f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41604835543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fcsqsvimbfyd67pwx9gxsxi0716cjsc-zsh-forgit-26.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5zsfwp3pg8dn42s2bx4w0sy5ajiv9fjs-zsh-forgit-26.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9wk094rzfjv8d49s8l6xipb3aw8l4h8-zsh-forgit-26.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsh-forgit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zsh-forgit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zsh-forgit
