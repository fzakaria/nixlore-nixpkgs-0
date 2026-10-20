From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.119 -> 1.123.1
Date: Tue, 20 Oct 2026 08:54:39 +0000
Message-ID: <573988.c6287260623@nixpkgs.nixlore.dev>
In-Reply-To: <573988@nixpkgs.nixlore.dev>
References: <573988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573988#issuecomment-6287260623
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573988`
Commit: [`c21bd455dbbb33d800899f28bdacad74624198a5`](https://github.com/NixOS/nixpkgs/commit/c21bd455dbbb33d800899f28bdacad74624198a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c21bd455dbbb33d800899f28bdacad74624198a5..pull/573988/head))
Merge: [`f963e81389f83b07f3200766c3da996db97e8148`](https://github.com/NixOS/nixpkgs/commit/f963e81389f83b07f3200766c3da996db97e8148)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39392400506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wa057acdlbzskh6fwmz2jd2vdzd1k7d-koboldcpp-1.123
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdpnbfvchqrh7m17ywd2wbhr0lk89f4y-koboldcpp-1.123
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- koboldcpp
