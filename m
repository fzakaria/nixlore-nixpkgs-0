From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.39.4 -> 0.40.1
Date: Thu, 12 Nov 2026 16:37:07 +0000
Message-ID: <586992.c6829654624@nixpkgs.nixlore.dev>
In-Reply-To: <586992@nixpkgs.nixlore.dev>
References: <586992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586992#issuecomment-6829654624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586992`
Commit: [`7630287def58011fd473a5679eebf63da5a7dcc2`](https://github.com/NixOS/nixpkgs/commit/7630287def58011fd473a5679eebf63da5a7dcc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7630287def58011fd473a5679eebf63da5a7dcc2..pull/586992/head))
Merge: [`487ba8ea255251d8812eb58408ed0a30285d6e20`](https://github.com/NixOS/nixpkgs/commit/487ba8ea255251d8812eb58408ed0a30285d6e20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43258106949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b42mnwkvqrb8hvw0a7smkfzfqrsm0h82-tanka-0.40.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n2risqfrwxsvxalz7m81blan7spnw1p-tanka-0.40.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98dicypnn9d8x63v339vin1ffik9wrs9-tanka-0.40.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tanka
