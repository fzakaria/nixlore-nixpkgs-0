From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gocardless-pro: 3.3.0 -> 3.28.0
Date: Sat, 31 Oct 2026 06:39:56 +0000
Message-ID: <522096.c6540187259@nixpkgs.nixlore.dev>
In-Reply-To: <522096@nixpkgs.nixlore.dev>
References: <522096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522096#issuecomment-6540187259
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522096`
Commit: [`a363d06af7d8d97a72962f92b830a991c954b3a6`](https://github.com/NixOS/nixpkgs/commit/a363d06af7d8d97a72962f92b830a991c954b3a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a363d06af7d8d97a72962f92b830a991c954b3a6..pull/522096/head))
Merge: [`494f04ea12d0166630109ca7430b84fb2c0e6e9b`](https://github.com/NixOS/nixpkgs/commit/494f04ea12d0166630109ca7430b84fb2c0e6e9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41176969614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5v24zvqag6phhdqly9czzx56jald844-python3.13-gocardless-pro-3.24.0 \
  /nix/store/yaj3sammkkmxb23qhxh4li1439pbqp1a-python3.13-gocardless-pro-3.24.0-dist \
  /nix/store/s3vxbxagdqhxdb2pwj6d5r5hx2nbhy6n-python3.14-gocardless-pro-3.24.0-dist \
  /nix/store/lzya9cbpic9mwm1dfs62zg4wy2vjll4c-python3.14-gocardless-pro-3.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wp078kak256mcsg83y870m57b8d79jc4-python3.14-gocardless-pro-3.24.0 \
  /nix/store/zmj67b1pzy0b1gz4l5dkx6pm7fxsslk2-python3.13-gocardless-pro-3.24.0 \
  /nix/store/6l8f78cpzn7nmpkgi4c74ps9pcvzh0cs-python3.14-gocardless-pro-3.24.0-dist \
  /nix/store/1azbwsalglc31bni0az90a95rgm61i25-python3.13-gocardless-pro-3.24.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skzqwpx4fb5jmhi67hr3s9rygy20mhjy-python3.14-gocardless-pro-3.24.0-dist \
  /nix/store/c2x4shnpr594v0szlxwda18kl47sgg09-python3.13-gocardless-pro-3.24.0 \
  /nix/store/lq53xsds29crzpw2gdqrw6r1biggks05-python3.13-gocardless-pro-3.24.0-dist \
  /nix/store/rx9r7220a2zh2hrz614nq7dnbygd6f7f-python3.14-gocardless-pro-3.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.gocardless-pro
- python314Packages.gocardless-pro

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.gocardless-pro
- python313Packages.gocardless-pro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.gocardless-pro
- python314Packages.gocardless-pro
