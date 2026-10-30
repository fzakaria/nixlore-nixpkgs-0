From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mado: 0.3.2 -> 0.4.0
Date: Fri, 30 Oct 2026 09:14:16 +0000
Message-ID: <579578.c6519235923@nixpkgs.nixlore.dev>
In-Reply-To: <579578@nixpkgs.nixlore.dev>
References: <579578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579578#issuecomment-6519235923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579578`
Commit: [`1a251f9b3969ee01b6442acd6708edeb9e3eb84c`](https://github.com/NixOS/nixpkgs/commit/1a251f9b3969ee01b6442acd6708edeb9e3eb84c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a251f9b3969ee01b6442acd6708edeb9e3eb84c..pull/579578/head))
Merge: [`c20dabf75c25e4d655ad025436e8e4852f3ef227`](https://github.com/NixOS/nixpkgs/commit/c20dabf75c25e4d655ad025436e8e4852f3ef227)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41029874440/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b10mpdn3b9bbcwg0vsy15mvygya13wmw-mado-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87gwcgw9s35iadv97bhd5ildnk17dkmb-mado-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0f45l68x4xkjxa3a7zx1b7b00wmd6gkc-mado-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mado

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mado

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mado
