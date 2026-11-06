From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-cli: 2.41.1 -> 2.42.0
Date: Fri, 06 Nov 2026 00:56:08 +0000
Message-ID: <583812.c6673688636@nixpkgs.nixlore.dev>
In-Reply-To: <583812@nixpkgs.nixlore.dev>
References: <583812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583812#issuecomment-6673688636
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583812`
Commit: [`f92d62e46369c5207959c64464e1a22cc525c80e`](https://github.com/NixOS/nixpkgs/commit/f92d62e46369c5207959c64464e1a22cc525c80e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f92d62e46369c5207959c64464e1a22cc525c80e..pull/583812/head))
Merge: [`29a95ce0b78b05d140ab91b1bf5d05da0f3adefd`](https://github.com/NixOS/nixpkgs/commit/29a95ce0b78b05d140ab91b1bf5d05da0f3adefd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139995105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kc4zk08ligd18g8lnkvsm6nbybprj5vj-1password-cli-2.42.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69v3dgzndla3va59fqn6ag2jqspzia9y-1password-cli-2.42.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r36zx89sk7s8rcfvlhayz8kcx4y445lk-1password-cli-2.42.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _1password-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _1password-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _1password-cli
