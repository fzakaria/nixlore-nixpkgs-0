From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.8.0 -> 3.8.4
Date: Wed, 18 Nov 2026 19:36:55 +0000
Message-ID: <589975.c6989426068@nixpkgs.nixlore.dev>
In-Reply-To: <589975@nixpkgs.nixlore.dev>
References: <589975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589975#issuecomment-6989426068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589975`
Commit: [`f0834d4abeb3d6f0207017397deef30d875cd276`](https://github.com/NixOS/nixpkgs/commit/f0834d4abeb3d6f0207017397deef30d875cd276) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0834d4abeb3d6f0207017397deef30d875cd276..pull/589975/head))
Merge: [`da2bf8a3a6d80cf20c0ec94d4a5b32c7e019e495`](https://github.com/NixOS/nixpkgs/commit/da2bf8a3a6d80cf20c0ec94d4a5b32c7e019e495)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44368202705/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0sqcma9x6msscph9ygzd8l30nkkp6jh-VASSAL-3.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs23kpj0ys7nl08b4arrn1qhjj8ira5p-VASSAL-3.8.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x448wlf9sp3x00727w9rn6pg05hwqyyh-VASSAL-3.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vassal
