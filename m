From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-ingress: 1.5.0 -> 1.6.0
Date: Fri, 06 Nov 2026 01:15:41 +0000
Message-ID: <583777.c6673989556@nixpkgs.nixlore.dev>
In-Reply-To: <583777@nixpkgs.nixlore.dev>
References: <583777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583777#issuecomment-6673989556
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583777`
Commit: [`6f948e5d980abe290a11cf7558aac563e56d1735`](https://github.com/NixOS/nixpkgs/commit/6f948e5d980abe290a11cf7558aac563e56d1735) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f948e5d980abe290a11cf7558aac563e56d1735..pull/583777/head))
Merge: [`6cd910d08cce95015686ae3d659583c9bca9d0d3`](https://github.com/NixOS/nixpkgs/commit/6cd910d08cce95015686ae3d659583c9bca9d0d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140979756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgfcvk6bd261lhgjdam0vdhhg0a0x3fh-livekit-ingress-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n543hvxcmbr42i09r8fkj89p2s2qrhsx-livekit-ingress-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qi7ckh2qzjdz99d5n9v2lkk033m6pn1z-livekit-ingress-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- livekit-ingress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- livekit-ingress

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- livekit-ingress
