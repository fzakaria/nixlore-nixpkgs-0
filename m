From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cel-go: 0.33.0 -> 0.33.4
Date: Wed, 11 Nov 2026 14:41:00 +0000
Message-ID: <584466.c6798792891@nixpkgs.nixlore.dev>
In-Reply-To: <584466@nixpkgs.nixlore.dev>
References: <584466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584466#issuecomment-6798792891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584466`
Commit: [`177cb22d0fd8b1980a8e4ef59504674278a11185`](https://github.com/NixOS/nixpkgs/commit/177cb22d0fd8b1980a8e4ef59504674278a11185) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/177cb22d0fd8b1980a8e4ef59504674278a11185..pull/584466/head))
Merge: [`af2029349e07a709758b92967c0ab6b39ff8516b`](https://github.com/NixOS/nixpkgs/commit/af2029349e07a709758b92967c0ab6b39ff8516b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43039417980/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1yki3whnripkj8sa2zaqrpn386v34xx2-cel-go-0.33.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/963z5kblsvn9lrqxrf5jr0ar9cyyxc4d-cel-go-0.33.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0nd1x70pr4ryg2kqaalbxyd7bznq5ww-cel-go-0.33.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cel-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cel-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cel-go
