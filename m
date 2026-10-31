From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-wtf: 0.4.5 -> 0.5.0
Date: Sat, 31 Oct 2026 02:23:12 +0000
Message-ID: <529113.c6537743858@nixpkgs.nixlore.dev>
In-Reply-To: <529113@nixpkgs.nixlore.dev>
References: <529113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529113#issuecomment-6537743858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 529113 --eval local`
Commit: [`92c065f658d521e39840d4c99efea8b9eb702098`](https://github.com/NixOS/nixpkgs/commit/92c065f658d521e39840d4c99efea8b9eb702098) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92c065f658d521e39840d4c99efea8b9eb702098..pull/529113/head))
Merge: [`19d847126bb7d4b10887fc41a4ab44edd948068f`](https://github.com/NixOS/nixpkgs/commit/19d847126bb7d4b10887fc41a4ab44edd948068f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41155529193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lwp5i5n5g7kddy1wymq9cb7dq6gah1d9-python3.14-starlette-wtf-0.5.0-dist \
  /nix/store/96m7p7z22aka0gib7qbcq77cs1xhmr0c-python3.13-starlette-wtf-0.5.0 \
  /nix/store/swm7pn2ksgx1ldqy3qa0vdgjdz6ydzdx-python3.13-starlette-wtf-0.5.0-dist \
  /nix/store/7j2ik5wgfx8icxmizvzx4zp1bh7iq7cx-python3.14-starlette-wtf-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14vjp6vy2ffly88fdn4alpjvr25pwbwj-python3.14-starlette-wtf-0.5.0-dist \
  /nix/store/xkrzqqn5pj4l3c7chyz8pjhbymjyrxia-python3.13-starlette-wtf-0.5.0-dist \
  /nix/store/0b3c1w70y6v8cnrjfshzypw4gskm5nv7-python3.13-starlette-wtf-0.5.0 \
  /nix/store/38byvm5qrzkl5n4n1y7w3lbi53z3q53a-python3.14-starlette-wtf-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fi7jif8rr7s5v7jr0043lgclw0bsnhi-python3.13-starlette-wtf-0.5.0 \
  /nix/store/d563g91zcszi3ngxhz7xbn8kc3242jix-python3.14-starlette-wtf-0.5.0 \
  /nix/store/kfzdrbzrln1p7xcnbsza00bpjjhwqygl-python3.13-starlette-wtf-0.5.0-dist \
  /nix/store/6mgzqvm4zb0n2gqg0cfrdinghcg9zirx-python3.14-starlette-wtf-0.5.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- beanhub-cli
- python313Packages.beanhub-cli
- irrd
- python314Packages.beanhub-cli

  :white_check_mark: 2 packages built:

- python314Packages.starlette-wtf
- python313Packages.starlette-wtf

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- beanhub-cli
- irrd
- python313Packages.beanhub-cli
- python314Packages.beanhub-cli

  :white_check_mark: 2 packages built:

- python313Packages.starlette-wtf
- python314Packages.starlette-wtf

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- beanhub-cli
- python313Packages.beanhub-cli
- python314Packages.beanhub-cli

  :white_check_mark: 2 packages built:

- python313Packages.starlette-wtf
- python314Packages.starlette-wtf
