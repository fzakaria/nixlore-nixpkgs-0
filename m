From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustywind: 0.28.0 -> 0.29.0
Date: Thu, 26 Nov 2026 01:54:10 +0000
Message-ID: <593245.c7180260966@nixpkgs.nixlore.dev>
In-Reply-To: <593245@nixpkgs.nixlore.dev>
References: <593245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593245#issuecomment-7180260966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593245`
Commit: [`a61346a816ce7cbb15f534a81d0c487014892efa`](https://github.com/NixOS/nixpkgs/commit/a61346a816ce7cbb15f534a81d0c487014892efa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a61346a816ce7cbb15f534a81d0c487014892efa..pull/593245/head))
Merge: [`2d4b5edc0c3048de780505e469f79c47e3f1f28b`](https://github.com/NixOS/nixpkgs/commit/2d4b5edc0c3048de780505e469f79c47e3f1f28b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738126089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9apfgcy91rfj8z9pnm9h6c6n5nlq6a2z-rustywind-0.29.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45h4zwp1ly5hrbjw0fidmxbgxrjjg82k-rustywind-0.29.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msi0yn8i7faldd1wa2grqxfp25x9q1jv-rustywind-0.29.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustywind

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustywind

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rustywind
