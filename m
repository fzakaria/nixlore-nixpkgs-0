From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: 1.2.0 -> 1.3.1
Date: Thu, 22 Oct 2026 06:23:26 +0000
Message-ID: <572092.c6334251520@nixpkgs.nixlore.dev>
In-Reply-To: <572092@nixpkgs.nixlore.dev>
References: <572092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572092#issuecomment-6334251520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572092`
Commit: [`0f58d38fcda6bfc4f2c1682931b7049df3f57917`](https://github.com/NixOS/nixpkgs/commit/0f58d38fcda6bfc4f2c1682931b7049df3f57917) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f58d38fcda6bfc4f2c1682931b7049df3f57917..pull/572092/head))
Merge: [`4409ad2c102f448c467647e43e48e37e389dd031`](https://github.com/NixOS/nixpkgs/commit/4409ad2c102f448c467647e43e48e37e389dd031)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39483204930/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jsdf54xls149kx2zzzj2b7490f783ay-tic-80-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbhgrflr8p3pn46wf3sf60p6j6bz141f-tic-80-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tic-80

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tic-80

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tic-80
