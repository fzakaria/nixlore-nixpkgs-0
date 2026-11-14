From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kestra: 2.0.0 -> 2.1.0
Date: Sat, 14 Nov 2026 07:35:04 +0000
Message-ID: <587861.c6873902846@nixpkgs.nixlore.dev>
In-Reply-To: <587861@nixpkgs.nixlore.dev>
References: <587861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587861#issuecomment-6873902846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587861`
Commit: [`ea46512cc3a1cecf914d27d3ecf1510cb9bc6f13`](https://github.com/NixOS/nixpkgs/commit/ea46512cc3a1cecf914d27d3ecf1510cb9bc6f13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea46512cc3a1cecf914d27d3ecf1510cb9bc6f13..pull/587861/head))
Merge: [`4bf8e8d106fa255cd3f05a8b2b4177118c9c24cd`](https://github.com/NixOS/nixpkgs/commit/4bf8e8d106fa255cd3f05a8b2b4177118c9c24cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571592250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bsxpjdzp7z5afhmc7qli33024314rxxj-python3.13-kestra-1.3.0 \
  /nix/store/1ca300nw54blwjbcadcpw77933aslcp8-python3.14-kestra-1.3.0-dist \
  /nix/store/sk9v3fmy8mbnrsjsbw1rpdawd1knn0b8-python3.14-kestra-1.3.0 \
  /nix/store/k8kgs2sy67dvpjfdzxwwpyrf0vkbkmi6-python3.13-kestra-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsvk5gyhdfl5wkv65sa6bv8q5wacsmmk-python3.14-kestra-1.3.0 \
  /nix/store/657yb7mgvp8kndyss016baafba87a3kw-python3.14-kestra-1.3.0-dist \
  /nix/store/6jp97rnll8fn1gg0rirqby09lw9iasxc-python3.13-kestra-1.3.0-dist \
  /nix/store/npnmknxsxvi4qz62illy6i4a8db26k8g-python3.13-kestra-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.kestra
- python313Packages.kestra

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.kestra
- python314Packages.kestra
