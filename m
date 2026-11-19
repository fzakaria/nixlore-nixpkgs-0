From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolblex: 0.17 -> 0.18
Date: Thu, 19 Nov 2026 01:09:37 +0000
Message-ID: <589259.c6996531804@nixpkgs.nixlore.dev>
In-Reply-To: <589259@nixpkgs.nixlore.dev>
References: <589259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589259#issuecomment-6996531804
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589259`
Commit: [`e9484e6d34966a744d6244ccb8b7dc5d1797e502`](https://github.com/NixOS/nixpkgs/commit/e9484e6d34966a744d6244ccb8b7dc5d1797e502) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9484e6d34966a744d6244ccb8b7dc5d1797e502..pull/589259/head))
Merge: [`784aab56fb422825f88525ddac65d16c664433dd`](https://github.com/NixOS/nixpkgs/commit/784aab56fb422825f88525ddac65d16c664433dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44431712306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp41d2nlk6l97x9a96xhjxn9gqdjd5bv-toolblex-0.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qvvnng98xk8zlbl1yna417ljxddd62d-toolblex-0.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/igfl3kzakfr26aliik434z1wdpzvdsph-toolblex-0.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- toolblex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- toolblex

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- toolblex
