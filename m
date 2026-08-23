From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfinder: 2.15.0 -> 2.16.0
Date: Sun, 23 Aug 2026 08:57:24 +0000
Message-ID: <555566.c5385176467@nixpkgs.nixlore.dev>
In-Reply-To: <555566@nixpkgs.nixlore.dev>
References: <555566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555566#issuecomment-5385176467
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555566`
Commit: [`aa8da3cf32294b7d9a1f2f45a70c5b976d389858`](https://github.com/NixOS/nixpkgs/commit/aa8da3cf32294b7d9a1f2f45a70c5b976d389858) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa8da3cf32294b7d9a1f2f45a70c5b976d389858..pull/555566/head))
Merge: [`3f125852da1e37361d9f2f6540d0df18be301e1b`](https://github.com/NixOS/nixpkgs/commit/3f125852da1e37361d9f2f6540d0df18be301e1b)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/32629399312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3b85gjdd6kms08si64116rx35064lyjk-easyeasm-1.0.6 \
  /nix/store/lks9xa9scddmks402zf5j9zzly42njfq-subfinder-2.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/52j945y6hh5ca8ca208yra3wg97rgyzn-easyeasm-1.0.6 \
  /nix/store/5b9yd55mf4lhmjxv9xv4c34aak57pbrz-subfinder-2.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fpqfhxclsaavd3zsh7x030r5pdvwixpy-easyeasm-1.0.6 \
  /nix/store/n5disnbjz8w3qnirkbw7s1zlqhhwd9qc-subfinder-2.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder
