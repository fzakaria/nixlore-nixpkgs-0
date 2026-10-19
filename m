From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less-unstable: init at 712
Date: Mon, 19 Oct 2026 23:56:06 +0000
Message-ID: <510218.c6279978841@nixpkgs.nixlore.dev>
In-Reply-To: <510218@nixpkgs.nixlore.dev>
References: <510218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510218#issuecomment-6279978841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 510218`
Commit: [`81bd650e8d01f9c076e706bd983719a687eefdd1`](https://github.com/NixOS/nixpkgs/commit/81bd650e8d01f9c076e706bd983719a687eefdd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81bd650e8d01f9c076e706bd983719a687eefdd1..pull/510218/head))
Merge: [`4f83379afc2c36f4ca4c94dc403be03006a2ea4a`](https://github.com/NixOS/nixpkgs/commit/4f83379afc2c36f4ca4c94dc403be03006a2ea4a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39343733676/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zvzhg8i72bnm1vzgf8984aq4vrlxrdbr-less-unstable-712 \
  /nix/store/bn04x3w80pcyrj0frhydh0dhz23ky44c-less-unstable-712-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlwxczrxbm3k0n474kvfglgp62qsm9hn-less-unstable-712-man \
  /nix/store/c6a4kiibqng7ihmwqhxc4vr1mhf784k7-less-unstable-712
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnv495x0sas40v7jp8m2fylkbjldscd5-less-unstable-712-man \
  /nix/store/l0z1vwsxp1xcgdm7lg40ixn6a6vp0y3s-less-unstable-712
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- less-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- less-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- less-unstable
