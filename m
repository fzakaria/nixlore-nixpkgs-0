From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uasiren: 0.0.1 -> 0.2.0
Date: Sun, 29 Nov 2026 06:36:55 +0000
Message-ID: <594830.c7251962729@nixpkgs.nixlore.dev>
In-Reply-To: <594830@nixpkgs.nixlore.dev>
References: <594830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594830#issuecomment-7251962729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594830`
Commit: [`4647dbaa9d7b02cc8ed9f5212769e0a9c1b50bb6`](https://github.com/NixOS/nixpkgs/commit/4647dbaa9d7b02cc8ed9f5212769e0a9c1b50bb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4647dbaa9d7b02cc8ed9f5212769e0a9c1b50bb6..pull/594830/head))
Merge: [`23093b156ff21e1d00a6e4600c42216810dee445`](https://github.com/NixOS/nixpkgs/commit/23093b156ff21e1d00a6e4600c42216810dee445)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46232162340/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmibdygykr7n0ar9fdkg3iyvwqvwn2bz-python3.14-uasiren-0.2.0-dist \
  /nix/store/4xmm98qn744jzqlnfzgw22y7bhgvsqa2-homeassistant-test-ukraine_alarm-2026.11.3 \
  /nix/store/r5vaxqhbi6lb67b5grdjj9jr7abvwwkz-python3.13-uasiren-0.2.0 \
  /nix/store/b5afbpfn1afa7f4nvv2dl9c6xc5dl4xg-python3.14-uasiren-0.2.0 \
  /nix/store/f6k91cb3vhv9p9f6zjr6waa9nfdgnwpz-python3.13-uasiren-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhpp4cwylvwh1426yazvniy5lg18l0r2-python3.14-uasiren-0.2.0-dist \
  /nix/store/hv5m9lixkrcd4asdynn3r5v7wiknsrs7-python3.13-uasiren-0.2.0 \
  /nix/store/7wdq2jz2q7wh884xy4gsjqzwaf9s7s1d-python3.14-uasiren-0.2.0 \
  /nix/store/p6lr0hg5saf2wamx1d2rsmzq6ksjzgkh-python3.13-uasiren-0.2.0-dist \
  /nix/store/shnxpsdp7a0h6f6633881hqnqprrzh4b-homeassistant-test-ukraine_alarm-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqvpfdwbbw1n3xzkrj7b5xy9ff4rj3bj-python3.13-uasiren-0.2.0-dist \
  /nix/store/a1sb2inlqb2pir7l3wgp2jmpnlh1vp9y-python3.14-uasiren-0.2.0 \
  /nix/store/8pj6zsapl93vad8g2cgfhhk1h7vd7s1r-python3.14-uasiren-0.2.0-dist \
  /nix/store/74ygyxm8hrjzf627vwr431l7vq0rq0p9-python3.13-uasiren-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.uasiren
- python314Packages.uasiren
- tests.home-assistant-components.ukraine_alarm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.uasiren
- python313Packages.uasiren
- tests.home-assistant-components.ukraine_alarm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.uasiren
- python314Packages.uasiren
