From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aperture: 0.5.0 -> 0.6.4
Date: Fri, 06 Nov 2026 02:38:23 +0000
Message-ID: <583462.c6675360133@nixpkgs.nixlore.dev>
In-Reply-To: <583462@nixpkgs.nixlore.dev>
References: <583462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583462#issuecomment-6675360133
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583462`
Commit: [`4c5c7eb783d0db3a201d6425c624ec7208952019`](https://github.com/NixOS/nixpkgs/commit/4c5c7eb783d0db3a201d6425c624ec7208952019) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c5c7eb783d0db3a201d6425c624ec7208952019..pull/583462/head))
Merge: [`2b95c3e9344d9e48759386ab4f6d40d33f99fb9d`](https://github.com/NixOS/nixpkgs/commit/2b95c3e9344d9e48759386ab4f6d40d33f99fb9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42150812958/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ppk0kxc9i8vp298qs56xi4z12qz4j104-aperture-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vj3w3yqbvsz1jvr7vgqz58hakfr6q0c-aperture-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lpz39k7d5rxjvdh6qrxqv6cm5qaz0a1-aperture-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aperture

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aperture

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aperture
