From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aver: 0.30.0 -> 0.33.0
Date: Wed, 11 Nov 2026 14:18:24 +0000
Message-ID: <584724.c6798259487@nixpkgs.nixlore.dev>
In-Reply-To: <584724@nixpkgs.nixlore.dev>
References: <584724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584724#issuecomment-6798259487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584724`
Commit: [`8b861dfecaa2dbcee620454d6b0d16bb364a7ef3`](https://github.com/NixOS/nixpkgs/commit/8b861dfecaa2dbcee620454d6b0d16bb364a7ef3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b861dfecaa2dbcee620454d6b0d16bb364a7ef3..pull/584724/head))
Merge: [`4a98dcf5eb973cac2307adcd8e37513481bb76c1`](https://github.com/NixOS/nixpkgs/commit/4a98dcf5eb973cac2307adcd8e37513481bb76c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43034304635/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkq8m4qx79kfkd6syyrjvwjl02h588fz-aver-0.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq6i22ddbjjf81fil3vadgpld6ma0j7z-aver-0.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsh9n9b10czcfxbl3kyy04b5a2ba2cq6-aver-0.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aver
