From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Sat, 15 Aug 2026 05:21:55 +0000
Message-ID: <504917.c5300713146@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-5300713146
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 504917`
Commit: [`35307cb0851fb5f6b687e3f834b760ba3a533bba`](https://github.com/NixOS/nixpkgs/commit/35307cb0851fb5f6b687e3f834b760ba3a533bba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35307cb0851fb5f6b687e3f834b760ba3a533bba..pull/504917/head))
Merge: [`2bd52d5a97f336aaa5cdd4d0499541aa1dc9ad43`](https://github.com/NixOS/nixpkgs/commit/2bd52d5a97f336aaa5cdd4d0499541aa1dc9ad43)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31866383551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aq9vgpkfagfklp9xilvi4g28xwksbyph-miasma-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1iw5yq3bs8147zws43b7ba4ka9lk1al3-miasma-0.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- miasma

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- miasma

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- miasma
