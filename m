From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Tue, 20 Oct 2026 08:33:49 +0000
Message-ID: <504917.c6286889029@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-6286889029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 504917`
Commit: [`71957011e3732741c40a2f27c80656fe6ae024e0`](https://github.com/NixOS/nixpkgs/commit/71957011e3732741c40a2f27c80656fe6ae024e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71957011e3732741c40a2f27c80656fe6ae024e0..pull/504917/head))
Merge: [`d27cbc2562d683d94b83e296db65ecb10aaab39c`](https://github.com/NixOS/nixpkgs/commit/d27cbc2562d683d94b83e296db65ecb10aaab39c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39388842950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6n144v2igicvimvbg63bfpwvl93vvqy-miasma-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r605nkfn4nvcgl9f257xys7rsix89jn4-miasma-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kbvgrjc4lhwgbs72yfpjkklsary6890-miasma-0.4.3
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

  :white_check_mark: 1 package built:

- miasma
