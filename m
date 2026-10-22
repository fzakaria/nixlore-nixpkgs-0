From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gretl: 2026b -> 2026d
Date: Thu, 22 Oct 2026 05:10:31 +0000
Message-ID: <573439.c6333249699@nixpkgs.nixlore.dev>
In-Reply-To: <573439@nixpkgs.nixlore.dev>
References: <573439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573439#issuecomment-6333249699
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573439`
Commit: [`019f47eb1683171b1986611ed62dc55ffc84d765`](https://github.com/NixOS/nixpkgs/commit/019f47eb1683171b1986611ed62dc55ffc84d765) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/019f47eb1683171b1986611ed62dc55ffc84d765..pull/573439/head))
Merge: [`edb396f3346ab913d0b724461a77dfc4cc03278a`](https://github.com/NixOS/nixpkgs/commit/edb396f3346ab913d0b724461a77dfc4cc03278a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39425595915/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qgnyr0ss9gq5hai2s8l0acl4rnd2jqi-gretl-2026c
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wjfcfidd70612h2q0fspkxskbp3dr94-gretl-2026c
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hk0xnsp08yj83har5zrnjrihxk2r3hl-gretl-2026c
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gretl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gretl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gretl
