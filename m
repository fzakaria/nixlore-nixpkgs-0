From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xiu: 0.13.0 -> 0.14.0
Date: Tue, 20 Oct 2026 04:42:47 +0000
Message-ID: <574932.c6283556540@nixpkgs.nixlore.dev>
In-Reply-To: <574932@nixpkgs.nixlore.dev>
References: <574932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574932#issuecomment-6283556540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574932`
Commit: [`a58d603a5fc590ea47c95801b92a6dda3595ff85`](https://github.com/NixOS/nixpkgs/commit/a58d603a5fc590ea47c95801b92a6dda3595ff85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a58d603a5fc590ea47c95801b92a6dda3595ff85..pull/574932/head))
Merge: [`80a14528e8acb69cc63f23bb957e0864b210e962`](https://github.com/NixOS/nixpkgs/commit/80a14528e8acb69cc63f23bb957e0864b210e962)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39367619647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywnrgm14walvvzn1hkp1cawyljgfsc12-xiu-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z3an13cm44jjpk45zl7l39kz74jfc6g0-xiu-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2803bws7kswx8m182yxvhp3gk7irvvgd-xiu-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xiu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xiu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xiu
