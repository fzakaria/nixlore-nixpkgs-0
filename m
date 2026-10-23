From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.84 -> 0.85
Date: Fri, 23 Oct 2026 10:36:50 +0000
Message-ID: <553481.c6362976633@nixpkgs.nixlore.dev>
In-Reply-To: <553481@nixpkgs.nixlore.dev>
References: <553481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553481#issuecomment-6362976633
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553481`
Commit: [`6d1046e6b053fd096d7b0a563f0b43eefc869dd3`](https://github.com/NixOS/nixpkgs/commit/6d1046e6b053fd096d7b0a563f0b43eefc869dd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d1046e6b053fd096d7b0a563f0b43eefc869dd3..pull/553481/head))
Merge: [`ac9db65532ac3eec12ca32c729f197ac7c867084`](https://github.com/NixOS/nixpkgs/commit/ac9db65532ac3eec12ca32c729f197ac7c867084)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39938126697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yda1hjjanzapvnjz5vl1x7ywdjr8wwdb-putty-0.85
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfc7i0pqigcqi5zyaq34cwlq5nv7h27f-putty-0.85
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4b26x2l7jrzq0an4lpxcvcxpj1amiir-putty-0.85
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- putty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- putty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- putty
