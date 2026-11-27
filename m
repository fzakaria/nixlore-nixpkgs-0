From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjvcprojector: 2.1.1 -> 2.1.2
Date: Fri, 27 Nov 2026 05:34:08 +0000
Message-ID: <593482.c7210747088@nixpkgs.nixlore.dev>
In-Reply-To: <593482@nixpkgs.nixlore.dev>
References: <593482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593482#issuecomment-7210747088
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593482`
Commit: [`31460c97e1337b24324eaad8c2f501afb40b610a`](https://github.com/NixOS/nixpkgs/commit/31460c97e1337b24324eaad8c2f501afb40b610a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31460c97e1337b24324eaad8c2f501afb40b610a..pull/593482/head))
Merge: [`d64471ee558f6acf02b0e69e37c53028854d4597`](https://github.com/NixOS/nixpkgs/commit/d64471ee558f6acf02b0e69e37c53028854d4597)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946100115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zc7jc4v3bx4sv1zr0ajdanlj4zihzv9g-python3.13-pyjvcprojector-2.1.2-dist \
  /nix/store/bbsijgyqdff62fv20v80wl3dbb9czazq-python3.14-pyjvcprojector-2.1.2 \
  /nix/store/vgndsfgwll08r2yy2g03a7hfsn1s80sy-python3.14-pyjvcprojector-2.1.2-dist \
  /nix/store/vnhr4qk5d1nyvyxl6dkx0jp7hsbpr0r5-homeassistant-test-jvc_projector-2026.11.3 \
  /nix/store/v29v0i9j235mr844fzb1czs21wv7dpp8-python3.13-pyjvcprojector-2.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4krld6p5zz999izl31x4sspbaii4i8qq-python3.14-pyjvcprojector-2.1.2 \
  /nix/store/wg7pm64rly0k8i5kdz6x6hbkgcsgkqk3-python3.13-pyjvcprojector-2.1.2 \
  /nix/store/7v8dx72yidcs2izw3wxv63a6yn8c8bks-python3.13-pyjvcprojector-2.1.2-dist \
  /nix/store/5bzmbjz7yjs92f9vscbkl66a1yl9hap1-python3.14-pyjvcprojector-2.1.2-dist \
  /nix/store/3apd6hwm4kcbx5dh936m99bimf7xyj8p-homeassistant-test-jvc_projector-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8x2vfbgjwr81nm211h0r45pxj2yw10a-python3.14-pyjvcprojector-2.1.2 \
  /nix/store/qfnvilnfaz2hzika7f2l42kjz0ln8kz2-python3.13-pyjvcprojector-2.1.2 \
  /nix/store/vk1iniri22sfah186yfl85ii8g18gk2j-python3.14-pyjvcprojector-2.1.2-dist \
  /nix/store/9ilb2ddss3hdyp58lf9qj1mwk2q9pja7-python3.13-pyjvcprojector-2.1.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyjvcprojector
- python313Packages.pyjvcprojector
- tests.home-assistant-components.jvc_projector

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyjvcprojector
- python313Packages.pyjvcprojector
- tests.home-assistant-components.jvc_projector

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyjvcprojector
- python314Packages.pyjvcprojector
