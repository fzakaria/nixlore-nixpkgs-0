From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jacoco: 0.8.15 -> 0.8.16
Date: Thu, 12 Nov 2026 19:38:02 +0000
Message-ID: <586698.c6833973081@nixpkgs.nixlore.dev>
In-Reply-To: <586698@nixpkgs.nixlore.dev>
References: <586698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586698#issuecomment-6833973081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586698`
Commit: [`30506c38b2f17525acd4340f45515d70214d68bd`](https://github.com/NixOS/nixpkgs/commit/30506c38b2f17525acd4340f45515d70214d68bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30506c38b2f17525acd4340f45515d70214d68bd..pull/586698/head))
Merge: [`1f5ec7740e7b9b35e5e536df1dc6eab4e348b31e`](https://github.com/NixOS/nixpkgs/commit/1f5ec7740e7b9b35e5e536df1dc6eab4e348b31e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43291279338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrn5bzypdrkyhdw4pn81dvg5m7hlhrak-jacoco-0.8.16 \
  /nix/store/ww61s9d1dmvw1h7lm562l8zhjwywdksf-jacoco-0.8.16-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5wllml5wwvs177hns9b2q87875qx7sy-jacoco-0.8.16-doc \
  /nix/store/7l3zfgq4h40d5m09fzs485p53h07d5ld-jacoco-0.8.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v54wc6w19ns72akww50flnifdxkxibfw-jacoco-0.8.16-doc \
  /nix/store/3c0wbgbm80kdv4qzzmzbl14am4wxjm9p-jacoco-0.8.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jacoco

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jacoco

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jacoco
