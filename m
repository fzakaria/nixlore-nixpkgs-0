From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 5.0.2 -> 5.1.0
Date: Wed, 11 Nov 2026 11:52:47 +0000
Message-ID: <585128.c6795075463@nixpkgs.nixlore.dev>
In-Reply-To: <585128@nixpkgs.nixlore.dev>
References: <585128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585128#issuecomment-6795075463
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585128`
Commit: [`0f43e7692ee3fd6618290f89e9900df5f31fe99d`](https://github.com/NixOS/nixpkgs/commit/0f43e7692ee3fd6618290f89e9900df5f31fe99d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f43e7692ee3fd6618290f89e9900df5f31fe99d..pull/585128/head))
Merge: [`8b1c52ff53ea4614398a3281fb7ae153ece3dc8a`](https://github.com/NixOS/nixpkgs/commit/8b1c52ff53ea4614398a3281fb7ae153ece3dc8a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011220443/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmz2kripcli25bm7rqpcg9rdhlmgrv3f-irods-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hc3cd5lv1n43i44460qhf7bkqvdg42f8-irods-5.1.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- irods-icommands

  :white_check_mark: 1 package built:

- irods

---
### `aarch64-linux`

  :x: 1 package failed to build:

- irods-icommands

  :white_check_mark: 1 package built:

- irods
