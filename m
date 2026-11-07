From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.7.29 -> 3.8.0
Date: Sat, 07 Nov 2026 10:03:35 +0000
Message-ID: <578963.c6705386117@nixpkgs.nixlore.dev>
In-Reply-To: <578963@nixpkgs.nixlore.dev>
References: <578963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578963#issuecomment-6705386117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578963`
Commit: [`a6bba969561df6789948642b4a1ab2810a2bbc14`](https://github.com/NixOS/nixpkgs/commit/a6bba969561df6789948642b4a1ab2810a2bbc14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6bba969561df6789948642b4a1ab2810a2bbc14..pull/578963/head))
Merge: [`f3960d12e55a7bc2c0c886061c52f9f6afa7c977`](https://github.com/NixOS/nixpkgs/commit/f3960d12e55a7bc2c0c886061c52f9f6afa7c977)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42361971737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2p2zlypf13givwjf15gyl8sqy34rhxnw-VASSAL-3.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/158r1c4ygcyin18sa0x5vc59bxc602qc-VASSAL-3.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7in8racr5zrr366mkxw9x3r66vd8n49g-VASSAL-3.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vassal
