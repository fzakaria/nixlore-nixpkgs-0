From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codipack: 3.1.2 -> 3.1.3
Date: Fri, 30 Oct 2026 07:24:10 +0000
Message-ID: <580121.c6517311546@nixpkgs.nixlore.dev>
In-Reply-To: <580121@nixpkgs.nixlore.dev>
References: <580121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580121#issuecomment-6517311546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580121`
Commit: [`03ea5b4242419579df7d213e5bebeec7d0a06b2c`](https://github.com/NixOS/nixpkgs/commit/03ea5b4242419579df7d213e5bebeec7d0a06b2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03ea5b4242419579df7d213e5bebeec7d0a06b2c..pull/580121/head))
Merge: [`f6cc0ca90d2948e0c15a500e2ebc132ccfa3c241`](https://github.com/NixOS/nixpkgs/commit/f6cc0ca90d2948e0c15a500e2ebc132ccfa3c241)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019261129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gh73h11sjgcpi26gyyyljqii1fbd4lf-codipack-3.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jxhk72rqrlfkmja0y2f337qd0rqf1sx-codipack-3.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7d8j741ph442dfwjw953y9grxi7q49k-codipack-3.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codipack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- codipack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- codipack
