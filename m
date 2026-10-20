From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: init at 0-unstable-2025-06-10
Date: Tue, 20 Oct 2026 23:18:29 +0000
Message-ID: <493124.c6303960935@nixpkgs.nixlore.dev>
In-Reply-To: <493124@nixpkgs.nixlore.dev>
References: <493124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493124#issuecomment-6303960935
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 493124`
Commit: [`99a80e936e7bbb95ba85a511168e3febb3bb5271`](https://github.com/NixOS/nixpkgs/commit/99a80e936e7bbb95ba85a511168e3febb3bb5271) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99a80e936e7bbb95ba85a511168e3febb3bb5271..pull/493124/head))
Merge: [`de7c5a19e4492cbaf19e37b508cdf0da930ec0c8`](https://github.com/NixOS/nixpkgs/commit/de7c5a19e4492cbaf19e37b508cdf0da930ec0c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39512837418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kpb9mf8lr1gl6hvydynk8ank9hj0rjr1-waypoint-0-unstable-2025-06-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdbaqq8153na2p38x2iy56vqyblv50mb-waypoint-0-unstable-2025-06-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- waypoint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- waypoint

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
