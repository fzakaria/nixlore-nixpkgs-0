From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enzyme: 0.0.304 -> 0.0.312
Date: Tue, 17 Nov 2026 03:00:40 +0000
Message-ID: <588714.c6936705744@nixpkgs.nixlore.dev>
In-Reply-To: <588714@nixpkgs.nixlore.dev>
References: <588714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588714#issuecomment-6936705744
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588714`
Commit: [`3738c09422c132b57dcf54b99dbc6f2748a4b32c`](https://github.com/NixOS/nixpkgs/commit/3738c09422c132b57dcf54b99dbc6f2748a4b32c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3738c09422c132b57dcf54b99dbc6f2748a4b32c..pull/588714/head))
Merge: [`3e02d42cbe857af827e980c06c17072d7c5ca121`](https://github.com/NixOS/nixpkgs/commit/3e02d42cbe857af827e980c06c17072d7c5ca121)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43982594383/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asy07zjk38a8xhchk2av8cn1ady0pzmv-enzyme-0.0.310
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vylwlpyqcm6ff32dk946h1pr4swb6prl-enzyme-0.0.310
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bifp5kg0cxakx1wn5cdq55l2hpr042d0-enzyme-0.0.310
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- enzyme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- enzyme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- enzyme
