From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-wanxiang: 18.1.10 -> 18.1.14
Date: Fri, 20 Nov 2026 20:58:41 +0000
Message-ID: <590789.c7050464767@nixpkgs.nixlore.dev>
In-Reply-To: <590789@nixpkgs.nixlore.dev>
References: <590789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590789#issuecomment-7050464767
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590789`
Commit: [`b313c8fb91114c3c7373a2636e495a487b867bd8`](https://github.com/NixOS/nixpkgs/commit/b313c8fb91114c3c7373a2636e495a487b867bd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b313c8fb91114c3c7373a2636e495a487b867bd8..pull/590789/head))
Merge: [`362f10099143f7218e6bbebb99965acdc292acfe`](https://github.com/NixOS/nixpkgs/commit/362f10099143f7218e6bbebb99965acdc292acfe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44815535331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bxzchycg4q8vnmlar0mwr1kfg6hzhv6-rime-wanxiang-18.1.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yv72cpmaiczz0cc1pbv6jjdm8f89a08r-rime-wanxiang-18.1.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hmdybi672flg4jj6hjd3zpajayqgg0d-rime-wanxiang-18.1.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rime-wanxiang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rime-wanxiang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rime-wanxiang
