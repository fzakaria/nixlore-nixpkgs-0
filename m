From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Fri, 20 Nov 2026 14:13:32 +0000
Message-ID: <576868.c7041725773@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-7041725773
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576868`
Commit: [`a4ea005e175546cb857ae50e733ac3049706ebc1`](https://github.com/NixOS/nixpkgs/commit/a4ea005e175546cb857ae50e733ac3049706ebc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4ea005e175546cb857ae50e733ac3049706ebc1..pull/576868/head))
Merge: [`19330ea8d820626e4976716e61310b5b335902fb`](https://github.com/NixOS/nixpkgs/commit/19330ea8d820626e4976716e61310b5b335902fb)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/44596614124/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/71s8a8qvpvnazqi8kxcaqdcz1ihx3x2b-siyuan-3.8.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/nrb0f4wma8i3jkgz8hk8rd42gkl9jh12-siyuan-3.8.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- siyuan
