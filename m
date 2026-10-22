From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfe: 2.1.11 -> 2.1.13
Date: Thu, 22 Oct 2026 05:21:29 +0000
Message-ID: <573184.c6333392121@nixpkgs.nixlore.dev>
In-Reply-To: <573184@nixpkgs.nixlore.dev>
References: <573184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573184#issuecomment-6333392121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573184`
Commit: [`7b5e952ef6ae1e1164f84d1394f5c4fa118789c0`](https://github.com/NixOS/nixpkgs/commit/7b5e952ef6ae1e1164f84d1394f5c4fa118789c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b5e952ef6ae1e1164f84d1394f5c4fa118789c0..pull/573184/head))
Merge: [`90ea2c0b9b60ca520f26ff31395706fe4da36838`](https://github.com/NixOS/nixpkgs/commit/90ea2c0b9b60ca520f26ff31395706fe4da36838)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39435765303/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92xcymypazcmj01fkc7a6y5g0979kv0r-xfe-2.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zi53g96l3fbxkr9rvqqcx0gfnv1851yh-xfe-2.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfe

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
