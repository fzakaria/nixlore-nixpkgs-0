From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuban: 0.9.1 -> 0.10.2
Date: Fri, 23 Oct 2026 03:50:34 +0000
Message-ID: <558219.c6356932357@nixpkgs.nixlore.dev>
In-Reply-To: <558219@nixpkgs.nixlore.dev>
References: <558219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558219#issuecomment-6356932357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558219`
Commit: [`3f6249bf018632570cada705a52ba9c40934bde6`](https://github.com/NixOS/nixpkgs/commit/3f6249bf018632570cada705a52ba9c40934bde6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f6249bf018632570cada705a52ba9c40934bde6..pull/558219/head))
Merge: [`b9620c8a2c26e30b46a5feac4ca3aa878da13fce`](https://github.com/NixOS/nixpkgs/commit/b9620c8a2c26e30b46a5feac4ca3aa878da13fce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39896236055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i9r92fbwdxd18vsc0bi6y5xlbryfvf9i-zuban-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxcgs4sc1bq0lfhr1vl8vgg9jan7gv60-zuban-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/da7mcbl34g4x9qh4hjnks75aswv8mkl4-zuban-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zuban

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zuban
