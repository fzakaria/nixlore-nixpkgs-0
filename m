From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clion: 2026.2.0.1 -> 2026.2.4
Date: Fri, 30 Oct 2026 18:37:20 +0000
Message-ID: <567016.c6530677967@nixpkgs.nixlore.dev>
In-Reply-To: <567016@nixpkgs.nixlore.dev>
References: <567016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567016#issuecomment-6530677967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567016`
Commit: [`8a18d9690047eedacaad97eb91436349301ac12b`](https://github.com/NixOS/nixpkgs/commit/8a18d9690047eedacaad97eb91436349301ac12b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a18d9690047eedacaad97eb91436349301ac12b..pull/567016/head))
Merge: [`a01f17412b72fa68cfef197c5ff03ccc0637ff95`](https://github.com/NixOS/nixpkgs/commit/a01f17412b72fa68cfef197c5ff03ccc0637ff95)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41103527232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xvclnrg8j2cwrrxms2jlww3scgq1qxp-clion-2026.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0f2h2fwn0va3f5l6pdbfxnwsnwr67i7-clion-2026.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fxdywbklkx8nf015hn2w5ccmwmbqhg7c-clion-2026.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clion

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clion
