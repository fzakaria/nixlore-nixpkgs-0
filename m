From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rea: 6.8.0 -> 6.9.0
Date: Sat, 14 Nov 2026 08:06:11 +0000
Message-ID: <587921.c6874288933@nixpkgs.nixlore.dev>
In-Reply-To: <587921@nixpkgs.nixlore.dev>
References: <587921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587921#issuecomment-6874288933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587921`
Commit: [`0c419d8ad9782d4e8e8cff2b8d4ec7b9bfc137a8`](https://github.com/NixOS/nixpkgs/commit/0c419d8ad9782d4e8e8cff2b8d4ec7b9bfc137a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c419d8ad9782d4e8e8cff2b8d4ec7b9bfc137a8..pull/587921/head))
Merge: [`a3d536d971564f762e8deeb062b3aeab95ca6373`](https://github.com/NixOS/nixpkgs/commit/a3d536d971564f762e8deeb062b3aeab95ca6373)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43573485009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n5j4hl8igklysp0dsx5vi7gr8n1pna7s-rea-6.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gm38h1j57ip7q877wxiifbjb5k3hdhy-rea-6.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1q9kafqzcipc9fyghl3mwhzb43yxdjyl-rea-6.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rea

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rea
