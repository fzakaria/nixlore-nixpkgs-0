From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.8.21 -> 2.8.22
Date: Wed, 11 Nov 2026 12:52:08 +0000
Message-ID: <585867.c6796322012@nixpkgs.nixlore.dev>
In-Reply-To: <585867@nixpkgs.nixlore.dev>
References: <585867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585867#issuecomment-6796322012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585867`
Commit: [`74a729c15960352d7774417eb044f8143531ac0a`](https://github.com/NixOS/nixpkgs/commit/74a729c15960352d7774417eb044f8143531ac0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74a729c15960352d7774417eb044f8143531ac0a..pull/585867/head))
Merge: [`d4ad9ed2f20d556ce67e7134b0845bf7eace4af2`](https://github.com/NixOS/nixpkgs/commit/d4ad9ed2f20d556ce67e7134b0845bf7eace4af2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43022536810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdhprfwxf407z2y0cj2gn1dvdqv5vyar-cloudlog-2.8.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9yr7am45my93yfgsz5lzcg1r5pvijyyx-cloudlog-2.8.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17hx6pdn012rrg50121j5pisfjp0plqz-cloudlog-2.8.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudlog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudlog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudlog
