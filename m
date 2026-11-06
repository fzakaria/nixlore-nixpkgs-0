From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-atlas: 0.16.3 -> 0.16.4
Date: Fri, 06 Nov 2026 01:56:28 +0000
Message-ID: <583549.c6674767760@nixpkgs.nixlore.dev>
In-Reply-To: <583549@nixpkgs.nixlore.dev>
References: <583549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583549#issuecomment-6674767760
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583549`
Commit: [`c51afc7e895dbe49cd2081f7fc1d99e1af09397b`](https://github.com/NixOS/nixpkgs/commit/c51afc7e895dbe49cd2081f7fc1d99e1af09397b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c51afc7e895dbe49cd2081f7fc1d99e1af09397b..pull/583549/head))
Merge: [`05b9e4ea680c7de01ad473a1ed256869a26fdc3a`](https://github.com/NixOS/nixpkgs/commit/05b9e4ea680c7de01ad473a1ed256869a26fdc3a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146004550/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kskjgfv1pijmf9hywgzv716bhkqyf191-atlas-0.16.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2b4nc1ck7zj6lxy2cbhpr6knrwm9pg6-atlas-0.16.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmhgqvp9sghgaxywb5clfasxpdpb5f0y-atlas-0.16.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nim-atlas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nim-atlas

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nim-atlas
