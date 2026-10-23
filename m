From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clpeak: 2.0.13 -> 3.0.4
Date: Fri, 23 Oct 2026 07:46:01 +0000
Message-ID: <554978.c6360095505@nixpkgs.nixlore.dev>
In-Reply-To: <554978@nixpkgs.nixlore.dev>
References: <554978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554978#issuecomment-6360095505
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554978`
Commit: [`795da5b3ad70e54627e526c443feb0af0cd0a82b`](https://github.com/NixOS/nixpkgs/commit/795da5b3ad70e54627e526c443feb0af0cd0a82b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/795da5b3ad70e54627e526c443feb0af0cd0a82b..pull/554978/head))
Merge: [`c8031b3f488735bc4101802a4a0380425bedbeae`](https://github.com/NixOS/nixpkgs/commit/c8031b3f488735bc4101802a4a0380425bedbeae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39919323445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mc37zb36567l3nayrxk7dw974frmnz59-clpeak-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qajnc354fzykqqrj8lfsn23ab3xi5sry-clpeak-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clpeak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clpeak

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clpeak
