From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chglog: 0.7.4 -> 0.7.6
Date: Sat, 21 Nov 2026 23:33:41 +0000
Message-ID: <591124.c7070954057@nixpkgs.nixlore.dev>
In-Reply-To: <591124@nixpkgs.nixlore.dev>
References: <591124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591124#issuecomment-7070954057
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591124`
Commit: [`2fea1f0ded719cd90a4400ab3e5df1fa30640fe5`](https://github.com/NixOS/nixpkgs/commit/2fea1f0ded719cd90a4400ab3e5df1fa30640fe5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fea1f0ded719cd90a4400ab3e5df1fa30640fe5..pull/591124/head))
Merge: [`3a109605bba57f51cb68aab1a13a554bcdd7a738`](https://github.com/NixOS/nixpkgs/commit/3a109605bba57f51cb68aab1a13a554bcdd7a738)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44961049146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4anrrjylabzpbw9dii79lmcxp60wiw5d-chglog-0.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9wspwxrimgq2n5yavkzklvibapjd1s0-chglog-0.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qi2wqv2q4wakia6bqv47qkhwv2w3igv0-chglog-0.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chglog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chglog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chglog
