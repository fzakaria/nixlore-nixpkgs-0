From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-github: 1.11.1 -> 1.11.2
Date: Sat, 21 Nov 2026 22:32:27 +0000
Message-ID: <591239.c7070252647@nixpkgs.nixlore.dev>
In-Reply-To: <591239@nixpkgs.nixlore.dev>
References: <591239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591239#issuecomment-7070252647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591239`
Commit: [`57cf7e6e379f8e197dc9b3cf098c12b377b61268`](https://github.com/NixOS/nixpkgs/commit/57cf7e6e379f8e197dc9b3cf098c12b377b61268) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57cf7e6e379f8e197dc9b3cf098c12b377b61268..pull/591239/head))
Merge: [`111b2cd497ccb8c237f44ca84f38eb336117aa8b`](https://github.com/NixOS/nixpkgs/commit/111b2cd497ccb8c237f44ca84f38eb336117aa8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956584018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8p7s3xdk0w22fb6nbmdlfk6qi667jpz5-steampipe-plugin-github-1.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hj9lzffh6r2yx84681yk0jc8i984fz8d-steampipe-plugin-github-1.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/llaw2frzicjavm54j1x51qwa5hd83xsh-steampipe-plugin-github-1.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-github
