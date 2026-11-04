From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.5.0 -> 5.6.3
Date: Wed, 04 Nov 2026 20:26:57 +0000
Message-ID: <577735.c6641288554@nixpkgs.nixlore.dev>
In-Reply-To: <577735@nixpkgs.nixlore.dev>
References: <577735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577735#issuecomment-6641288554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 577735`
Commit: [`500c0d794e7c597d15b4ca1ba901f3b42897b5c7`](https://github.com/NixOS/nixpkgs/commit/500c0d794e7c597d15b4ca1ba901f3b42897b5c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/500c0d794e7c597d15b4ca1ba901f3b42897b5c7..pull/577735/head))
Merge: [`0cce8e2fc86ee2ebbb67ff75c94a18d9ea232b1d`](https://github.com/NixOS/nixpkgs/commit/0cce8e2fc86ee2ebbb67ff75c94a18d9ea232b1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41905669624/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z012vbi4qlp4rvy3is7s7armpxfrxfda-davis-5.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23wfnym0b3mjjfy1f60a06n667ppkkhi-davis-5.6.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n9b7r6lr85n42ddrgvm5a3lvigb0is6-davis-5.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- davis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- davis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- davis
