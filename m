From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: 0.4.3 -> 0.4.4
Date: Sat, 14 Nov 2026 19:28:45 +0000
Message-ID: <588024.c6883005152@nixpkgs.nixlore.dev>
In-Reply-To: <588024@nixpkgs.nixlore.dev>
References: <588024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588024#issuecomment-6883005152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588024`
Commit: [`e16222740136939f9816851a7e447de08b8991a4`](https://github.com/NixOS/nixpkgs/commit/e16222740136939f9816851a7e447de08b8991a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e16222740136939f9816851a7e447de08b8991a4..pull/588024/head))
Merge: [`0cde91d03b0b8e2c1d3395cbcc8e6777dd0d6274`](https://github.com/NixOS/nixpkgs/commit/0cde91d03b0b8e2c1d3395cbcc8e6777dd0d6274)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43631570146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/265rmcan2hdxx31jk04x088ck2k7n0f1-miasma-0.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c47w10ir81ml6fbf5l6x4cnqbq264k36-miasma-0.4.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g50cpk0jagygfr3yxiac7g43gmhhydip-miasma-0.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miasma
