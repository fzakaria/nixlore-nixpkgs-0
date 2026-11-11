From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snazy: 0.59.0 -> 0.59.1
Date: Wed, 11 Nov 2026 14:47:08 +0000
Message-ID: <584384.c6798950842@nixpkgs.nixlore.dev>
In-Reply-To: <584384@nixpkgs.nixlore.dev>
References: <584384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584384#issuecomment-6798950842
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584384`
Commit: [`c1060c1eb547973170dbf68afcc513ab4b87a033`](https://github.com/NixOS/nixpkgs/commit/c1060c1eb547973170dbf68afcc513ab4b87a033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1060c1eb547973170dbf68afcc513ab4b87a033..pull/584384/head))
Merge: [`96f24093dea83258178384b358a9236a1b6d29e2`](https://github.com/NixOS/nixpkgs/commit/96f24093dea83258178384b358a9236a1b6d29e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43040437795/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hg1i4gsi5207rinafr4dxzyvqa9c94s8-snazy-0.59.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nfm0dsaqp90g3i7bli3q5ldj6m8j8bq-snazy-0.59.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8c5qvyzyg9vmqjrpnmqkg9m1h5z4n8ki-snazy-0.59.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snazy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snazy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snazy
