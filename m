From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkik: 2.2.3 -> 2.2.4
Date: Wed, 14 Oct 2026 05:54:59 +0000
Message-ID: <573892.c6161921062@nixpkgs.nixlore.dev>
In-Reply-To: <573892@nixpkgs.nixlore.dev>
References: <573892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573892#issuecomment-6161921062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573892`
Commit: [`7bba76682e54cf77cf2dd43c6a9aafb8bc6272f9`](https://github.com/NixOS/nixpkgs/commit/7bba76682e54cf77cf2dd43c6a9aafb8bc6272f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bba76682e54cf77cf2dd43c6a9aafb8bc6272f9..pull/573892/head))
Merge: [`8a50caed0dc290de2140e4265e94d5551f583731`](https://github.com/NixOS/nixpkgs/commit/8a50caed0dc290de2140e4265e94d5551f583731)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38518420941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azwcxy7m3yqadbxvzyvga299mcxhhg3y-rkik-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/px5bxjicx658rbh915krm8jmvk2ghz8v-rkik-2.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asxbyd0as00zqnhb5zwh68x245byjv4c-rkik-2.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rkik
