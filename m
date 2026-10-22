From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 17.14.1 -> 18.0.1
Date: Thu, 22 Oct 2026 19:07:38 +0000
Message-ID: <562314.c6349014444@nixpkgs.nixlore.dev>
In-Reply-To: <562314@nixpkgs.nixlore.dev>
References: <562314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562314#issuecomment-6349014444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562314`
Commit: [`0d7fdb74c56edea6db950baa3d48d583f20920c4`](https://github.com/NixOS/nixpkgs/commit/0d7fdb74c56edea6db950baa3d48d583f20920c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d7fdb74c56edea6db950baa3d48d583f20920c4..pull/562314/head))
Merge: [`1c19ffad8bf7620f5248d9bb692c18286b778ebb`](https://github.com/NixOS/nixpkgs/commit/1c19ffad8bf7620f5248d9bb692c18286b778ebb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39836586444/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yawcsg8q390igv5a0yqh8jck36v22jb3-schemacrawler-17.15.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qca90ka4j4ygfgpzcx8g8dcxh535la4-schemacrawler-17.15.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65n3c57jxdcjl9jmsp36x78kkwzq2q16-schemacrawler-17.15.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- schemacrawler
