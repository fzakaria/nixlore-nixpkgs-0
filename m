From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metropolis: init at 0.1.3
Date: Tue, 20 Oct 2026 23:57:40 +0000
Message-ID: <501525.c6304508305@nixpkgs.nixlore.dev>
In-Reply-To: <501525@nixpkgs.nixlore.dev>
References: <501525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501525#issuecomment-6304508305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 501525`
Commit: [`a71815175e4e56fe28525918601d35851e71f107`](https://github.com/NixOS/nixpkgs/commit/a71815175e4e56fe28525918601d35851e71f107) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a71815175e4e56fe28525918601d35851e71f107..pull/501525/head))
Merge: [`7bb8400437893862ca0a1d42693fad90a8d64162`](https://github.com/NixOS/nixpkgs/commit/7bb8400437893862ca0a1d42693fad90a8d64162)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39517458779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6n7l4zmh60fd2c5mh23jrlmbp6xn9wsd-metropolis-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hg9ja5rh3yirahripi84nix266fmdcz5-metropolis-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxzxyq38g0dcqb8v3m1zm79c5mzrg0m8-metropolis-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metropolis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metropolis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metropolis
