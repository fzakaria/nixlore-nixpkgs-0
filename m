From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.4.21 -> 16.5.7
Date: Fri, 30 Oct 2026 19:45:36 +0000
Message-ID: <559731.c6532052322@nixpkgs.nixlore.dev>
In-Reply-To: <559731@nixpkgs.nixlore.dev>
References: <559731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559731#issuecomment-6532052322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559731`
Commit: [`8f7a85cc04cc138ad8f076563496b0127fd1f001`](https://github.com/NixOS/nixpkgs/commit/8f7a85cc04cc138ad8f076563496b0127fd1f001) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f7a85cc04cc138ad8f076563496b0127fd1f001..pull/559731/head))
Merge: [`5c4295a34f300367637ad1c7f9e99b230b1d5677`](https://github.com/NixOS/nixpkgs/commit/5c4295a34f300367637ad1c7f9e99b230b1d5677)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41117256126/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycf13ryfz8q1952sz6d804zpjvhhx718-jmol-16.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/482kvxczhh60qg4hhcgzg6jwdk12yih7-jmol-16.5.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0k8vmc7p4wl1dsn3lwh4g1x4fia5sxsx-jmol-16.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jmol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jmol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jmol
