From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.8.5_1 -> 0.8.6
Date: Thu, 12 Nov 2026 15:52:56 +0000
Message-ID: <587061.c6828495707@nixpkgs.nixlore.dev>
In-Reply-To: <587061@nixpkgs.nixlore.dev>
References: <587061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587061#issuecomment-6828495707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587061`
Commit: [`777d9841a4dc922087bb8256dfb675c4763969f8`](https://github.com/NixOS/nixpkgs/commit/777d9841a4dc922087bb8256dfb675c4763969f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/777d9841a4dc922087bb8256dfb675c4763969f8..pull/587061/head))
Merge: [`0ea729819d969c47e9046eece1e93c6238ef4c4b`](https://github.com/NixOS/nixpkgs/commit/0ea729819d969c47e9046eece1e93c6238ef4c4b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43251085441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9lzsw56c0vzhmgy1jl32a8dw4b08a421-c3c-0.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y1ypcysyi66q3bxa2cykyn5h52zxxdy-c3c-0.8.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c3c

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- c3c

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c3c
