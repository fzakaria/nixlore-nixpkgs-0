From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kor: 0.6.9 -> 0.7.0
Date: Wed, 11 Nov 2026 10:26:55 +0000
Message-ID: <586628.c6793368452@nixpkgs.nixlore.dev>
In-Reply-To: <586628@nixpkgs.nixlore.dev>
References: <586628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586628#issuecomment-6793368452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586628`
Commit: [`9e6436c8b1419055ff9ad94c8dcdb0174ff9ceaa`](https://github.com/NixOS/nixpkgs/commit/9e6436c8b1419055ff9ad94c8dcdb0174ff9ceaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e6436c8b1419055ff9ad94c8dcdb0174ff9ceaa..pull/586628/head))
Merge: [`a198415f5156136504809942c1f53ce12c3f3ad6`](https://github.com/NixOS/nixpkgs/commit/a198415f5156136504809942c1f53ce12c3f3ad6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002495307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq1grqxr1127jsj1iiy25an6xxazq53w-kor-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cyfwkndx86gghiyplal9nbflhvdb68ar-kor-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wksizhz2n479qgxxk4g6v0d0hw8c86j-kor-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kor
