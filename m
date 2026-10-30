From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.83.0 -> 1.1.0
Date: Fri, 30 Oct 2026 20:11:22 +0000
Message-ID: <559178.c6532503441@nixpkgs.nixlore.dev>
In-Reply-To: <559178@nixpkgs.nixlore.dev>
References: <559178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559178#issuecomment-6532503441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030201122.SP24KlZv3zKCOt4O_ND8k5w3k40urIp6cy6lpWwpAwI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559178`
Commit: [`ac43b306d43b3b87237648c6c261579e201fb33c`](https://github.com/NixOS/nixpkgs/commit/ac43b306d43b3b87237648c6c261579e201fb33c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac43b306d43b3b87237648c6c261579e201fb33c..pull/559178/head))
Merge: [`67bfe3199b8850520989ada04362738b140e0225`](https://github.com/NixOS/nixpkgs/commit/67bfe3199b8850520989ada04362738b140e0225)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41120064073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shx4wxrbfwz9s2g75njda06kk5743sda-zarf-0.88.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kigvgpylnxv378lybgjp44jyrq93kdhn-zarf-0.88.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7cz7cxc5sbi31ckrw8j718289x8l3zs-zarf-0.88.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zarf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zarf
