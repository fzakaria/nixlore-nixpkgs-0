From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.9.1 -> 2026.10.0
Date: Sun, 25 Oct 2026 02:39:06 +0000
Message-ID: <576278.c6392550427@nixpkgs.nixlore.dev>
In-Reply-To: <576278@nixpkgs.nixlore.dev>
References: <576278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576278#issuecomment-6392550427
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576278`
Commit: [`af60357e7a1885c2e19d9394972021851f499b0d`](https://github.com/NixOS/nixpkgs/commit/af60357e7a1885c2e19d9394972021851f499b0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af60357e7a1885c2e19d9394972021851f499b0d..pull/576278/head))
Merge: [`0b002e832f67433761668df9d50f6789b4d38ddd`](https://github.com/NixOS/nixpkgs/commit/0b002e832f67433761668df9d50f6789b4d38ddd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40154247222/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnj4qdk0vz52wsjva04xjxjkrazcq0j1-bitwarden-desktop-2026.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4rwx1z9ki0f7phf1x1qcx5mibv3hmlx-bitwarden-desktop-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0jaxb959fr0fd4zryjjxa7zalzc568j-bitwarden-desktop-2026.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bitwarden-desktop
