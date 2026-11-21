From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payme: 1.3.1 -> 1.5.1
Date: Sat, 21 Nov 2026 22:23:26 +0000
Message-ID: <591312.c7070147215@nixpkgs.nixlore.dev>
In-Reply-To: <591312@nixpkgs.nixlore.dev>
References: <591312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591312#issuecomment-7070147215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591312`
Commit: [`e7afea5e18576f25f45e9a3eaafe1b34e079a81d`](https://github.com/NixOS/nixpkgs/commit/e7afea5e18576f25f45e9a3eaafe1b34e079a81d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7afea5e18576f25f45e9a3eaafe1b34e079a81d..pull/591312/head))
Merge: [`cebbf7a4be7351c7308b195e30cc8969f604c95a`](https://github.com/NixOS/nixpkgs/commit/cebbf7a4be7351c7308b195e30cc8969f604c95a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955761565/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s6gzvi266qh65h672zqmzkhdvmpapv0-payme-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26zylfvfi6rqdcz61hm9vn538b4qy8s3-payme-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kzhi2bkp50922vx7wm7izh8d6b08cac-payme-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- payme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- payme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- payme
