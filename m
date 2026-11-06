From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 7.83 -> 7.86
Date: Fri, 06 Nov 2026 01:07:33 +0000
Message-ID: <583778.c6673865008@nixpkgs.nixlore.dev>
In-Reply-To: <583778@nixpkgs.nixlore.dev>
References: <583778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583778#issuecomment-6673865008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583778`
Commit: [`9be0a622cdf6dbe269a1a54482acac5c24361a91`](https://github.com/NixOS/nixpkgs/commit/9be0a622cdf6dbe269a1a54482acac5c24361a91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9be0a622cdf6dbe269a1a54482acac5c24361a91..pull/583778/head))
Merge: [`0249f5e1b9cef08e061114804c63de0c670f6a32`](https://github.com/NixOS/nixpkgs/commit/0249f5e1b9cef08e061114804c63de0c670f6a32)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140901867/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8p2s5vwk6x9fhvzcq5b1svp44azrchss-reaper-7.84
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmhb24b0c3dkg7gvd9jjrcvvsvnkg2ip-reaper-7.84
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9qy7g09a718y1cpii98gm01bd8mdwhw-reaper-7.84
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reaper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reaper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reaper
