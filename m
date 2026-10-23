From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tilelang: 0.1.13 -> 0.1.14
Date: Fri, 23 Oct 2026 03:37:15 +0000
Message-ID: <559370.c6356775344@nixpkgs.nixlore.dev>
In-Reply-To: <559370@nixpkgs.nixlore.dev>
References: <559370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559370#issuecomment-6356775344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559370`
Commit: [`2f4f5537be964c88cbd1458f343a1c9088ebb242`](https://github.com/NixOS/nixpkgs/commit/2f4f5537be964c88cbd1458f343a1c9088ebb242) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f4f5537be964c88cbd1458f343a1c9088ebb242..pull/559370/head))
Merge: [`994f1eb12fa15cf188f202573294c831cee3665b`](https://github.com/NixOS/nixpkgs/commit/994f1eb12fa15cf188f202573294c831cee3665b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888809440/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vy2sjqz9v5k9za1m3j3yhhpjfb6s2nby-python3.14-tilelang-0.1.14-dist \
  /nix/store/v2y86v0fj8xwx0rcas6qs15i4yh3w69g-python3.14-tilelang-0.1.14 \
  /nix/store/6xkzl0pggfwd9r3rd43gn98p0b8j01rc-python3.13-tilelang-0.1.14-dist \
  /nix/store/agk2kixlfp5pv6pfhqcmrif75wmd904p-python3.13-tilelang-0.1.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c2x4lx1417ma9d5zlygj59p57disz5d-python3.14-tilelang-0.1.14 \
  /nix/store/xpkkayybqq9qg76bmi36rnsx7q58yg4k-python3.13-tilelang-0.1.14-dist \
  /nix/store/zm6z2p60kkcpcbq182v90szycd58ixvz-python3.13-tilelang-0.1.14 \
  /nix/store/7949c839czic5jc7wg1njw21iz1jrw1p-python3.14-tilelang-0.1.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1ammgqbrwa6sp2z7b3d3c5j1zg5jhkp-python3.13-tilelang-0.1.14-dist \
  /nix/store/3mln3qw8vkbliz3wxprydi25j9qcind1-python3.14-tilelang-0.1.14-dist \
  /nix/store/ax0mgxza8bcjgx7wk1c3kc9fz1vy75rx-python3.13-tilelang-0.1.14 \
  /nix/store/mclmxg9niihz0x2bwqzkx1c36yd42x1q-python3.14-tilelang-0.1.14
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tilelang
- python313Packages.tilelang

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tilelang
- python313Packages.tilelang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tilelang
- python314Packages.tilelang
