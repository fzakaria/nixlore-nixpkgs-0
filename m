From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visusort: init at 0-unstable-2025-09-02
Date: Tue, 20 Oct 2026 00:21:04 +0000
Message-ID: <433963.c6280315763@nixpkgs.nixlore.dev>
In-Reply-To: <433963@nixpkgs.nixlore.dev>
References: <433963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433963#issuecomment-6280315763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 433963`
Commit: [`2d99f561ced285f4ea98e87bed2920fe10506c1a`](https://github.com/NixOS/nixpkgs/commit/2d99f561ced285f4ea98e87bed2920fe10506c1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d99f561ced285f4ea98e87bed2920fe10506c1a..pull/433963/head))
Merge: [`facbd18c7c073f12a87bd6d598d958b29960b368`](https://github.com/NixOS/nixpkgs/commit/facbd18c7c073f12a87bd6d598d958b29960b368)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39346129048/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vabp4q9h5ny8wffqvn4fymlbp1dpqxlm-visusort-0-unstable-2025-09-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrh8lhgy8mj01nbffqalp8qvjrh9v2vf-visusort-0-unstable-2025-09-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f53c4ci61dl9z30bqbfh01ys9y38vjpy-visusort-0-unstable-2025-09-02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- visusort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- visusort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- visusort
