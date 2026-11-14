From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskwatch: 0.7.1 -> 0.7.2
Date: Sat, 14 Nov 2026 07:24:51 +0000
Message-ID: <587979.c6873780814@nixpkgs.nixlore.dev>
In-Reply-To: <587979@nixpkgs.nixlore.dev>
References: <587979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587979#issuecomment-6873780814
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587979`
Commit: [`1550e8edb1f64e808c49e0c7e40f86b86d9ba601`](https://github.com/NixOS/nixpkgs/commit/1550e8edb1f64e808c49e0c7e40f86b86d9ba601) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1550e8edb1f64e808c49e0c7e40f86b86d9ba601..pull/587979/head))
Merge: [`2c5e30ded022c18630219cdeca5efeb589978c8c`](https://github.com/NixOS/nixpkgs/commit/2c5e30ded022c18630219cdeca5efeb589978c8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43570685732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8frix882r8h52hcg9b7kgcbbyb8jc3w0-diskwatch-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2jjwf1fc9hnwzpsdh92pmqbbvszvk3h-diskwatch-0.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jyzfnxzak93cwpaq2v6niicwx9smk234-diskwatch-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diskwatch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diskwatch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- diskwatch
