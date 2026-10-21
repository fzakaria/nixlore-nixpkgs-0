From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.43.132 -> 0.44.2
Date: Wed, 21 Oct 2026 22:28:02 +0000
Message-ID: <567801.c6327941213@nixpkgs.nixlore.dev>
In-Reply-To: <567801@nixpkgs.nixlore.dev>
References: <567801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567801#issuecomment-6327941213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567801`
Commit: [`bd61fda4c89b6b00c29f406d18a6222a67a358f8`](https://github.com/NixOS/nixpkgs/commit/bd61fda4c89b6b00c29f406d18a6222a67a358f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd61fda4c89b6b00c29f406d18a6222a67a358f8..pull/567801/head))
Merge: [`fab4247e6d6d93a015c905126a4b50be3b1d705a`](https://github.com/NixOS/nixpkgs/commit/fab4247e6d6d93a015c905126a4b50be3b1d705a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39685643141/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzj1d496cj9wxgvvb48cy2sfqgyqz162-infisical-0.44.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ikl60px6i1y2zxng2x30xvxs6mbvnyj-infisical-0.44.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4faxyrcjymmflqdwms4rd31fqr70b0n2-infisical-0.44.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- infisical
