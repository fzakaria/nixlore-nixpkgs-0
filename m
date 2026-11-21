From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjuice: 1.7.4 -> 1.7.6
Date: Sat, 21 Nov 2026 23:37:28 +0000
Message-ID: <591108.c7070996231@nixpkgs.nixlore.dev>
In-Reply-To: <591108@nixpkgs.nixlore.dev>
References: <591108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591108#issuecomment-7070996231
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591108`
Commit: [`00ca4e71ff54a75a8ecc74d274552d3ff4d66c7b`](https://github.com/NixOS/nixpkgs/commit/00ca4e71ff54a75a8ecc74d274552d3ff4d66c7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00ca4e71ff54a75a8ecc74d274552d3ff4d66c7b..pull/591108/head))
Merge: [`00562af02586dcd62d5df1a958eda37f864093d3`](https://github.com/NixOS/nixpkgs/commit/00562af02586dcd62d5df1a958eda37f864093d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44961524325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa2bi7sr74nmpn6y0kvx52mf4hq1nhvf-comrade-0.3.4 \
  /nix/store/skg875ndandg8sb1bbbnjzasxqx12pmp-libjuice-1.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iw0pbb6q2rj22xf4zfb0cs22hqskck4h-comrade-0.3.4 \
  /nix/store/d8d1jjy2vmr1xm3px3cn24xpjp8499kc-libjuice-1.7.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx27irlqm3caadg8n7m3mvysa5ivq4d1-libjuice-1.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libjuice
- comrade

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libjuice
- comrade

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libjuice
