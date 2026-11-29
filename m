From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokrazy: 0-unstable-2026-11-16 -> 0-unstable-2026-11-28
Date: Sun, 29 Nov 2026 00:05:37 +0000
Message-ID: <594754.c7247869866@nixpkgs.nixlore.dev>
In-Reply-To: <594754@nixpkgs.nixlore.dev>
References: <594754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594754#issuecomment-7247869866
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594754`
Commit: [`12cc2052d70b595b25dd8de5a59a0b082ccaa0c2`](https://github.com/NixOS/nixpkgs/commit/12cc2052d70b595b25dd8de5a59a0b082ccaa0c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12cc2052d70b595b25dd8de5a59a0b082ccaa0c2..pull/594754/head))
Merge: [`62441b4a986f3d9b6a701db6f5cdd5c44b8f448a`](https://github.com/NixOS/nixpkgs/commit/62441b4a986f3d9b6a701db6f5cdd5c44b8f448a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204003080/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbmrpj6gf4xf8i800sz0q823qr3kv3ly-gokrazy-0-unstable-2026-11-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgv15lxiyicvdyliv1n6fxpqzhzdq8md-gokrazy-0-unstable-2026-11-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lckhk1bm8bz033bn0mvv3ak1q8c87jq4-gokrazy-0-unstable-2026-11-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gokrazy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gokrazy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gokrazy
