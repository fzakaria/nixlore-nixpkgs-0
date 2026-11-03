From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm: 6.19.1 -> 6.19.4
Date: Tue, 03 Nov 2026 08:26:01 +0000
Message-ID: <581799.c6598869913@nixpkgs.nixlore.dev>
In-Reply-To: <581799@nixpkgs.nixlore.dev>
References: <581799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581799#issuecomment-6598869913
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581799`
Commit: [`3bbb048768dedb5fe4eee1bdd8ad93a3b9afe73d`](https://github.com/NixOS/nixpkgs/commit/3bbb048768dedb5fe4eee1bdd8ad93a3b9afe73d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bbb048768dedb5fe4eee1bdd8ad93a3b9afe73d..pull/581799/head))
Merge: [`953673ad608530cc585c9282be85b9f2a0562461`](https://github.com/NixOS/nixpkgs/commit/953673ad608530cc585c9282be85b9f2a0562461)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41600501413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b20myvysvwb445zv6z59ls47diqg5lby-civicrm-core-6.19.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcbvwlill81zb6zww9sbdhbg159h19wc-civicrm-core-6.19.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9r4l55lc3gqqdysbk7dywz1jqpxkpq1-civicrm-core-6.19.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- civicrm
