From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.insteon-frontend-home-assistant: 0.6.2 -> 0.7.0
Date: Wed, 21 Oct 2026 22:36:03 +0000
Message-ID: <567622.c6328069772@nixpkgs.nixlore.dev>
In-Reply-To: <567622@nixpkgs.nixlore.dev>
References: <567622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567622#issuecomment-6328069772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567622`
Commit: [`ef56594ef6172c91ffd0ad921be81913f19443e7`](https://github.com/NixOS/nixpkgs/commit/ef56594ef6172c91ffd0ad921be81913f19443e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef56594ef6172c91ffd0ad921be81913f19443e7..pull/567622/head))
Merge: [`874617e5cf94b788c48913352d653a31dc3a123c`](https://github.com/NixOS/nixpkgs/commit/874617e5cf94b788c48913352d653a31dc3a123c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39687313637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9px035nw3iwjy7h7wi617vxlzhrgk09z-homeassistant-test-insteon-2026.10.2 \
  /nix/store/v9251k2h2wpr0k2i4ir6jkd0djx6q12x-python3.13-insteon-frontend-home-assistant-0.7.0-dist \
  /nix/store/a5xsswq0w1v6aidp3ps22jdcpf3jxsfq-python3.14-insteon-frontend-home-assistant-0.7.0 \
  /nix/store/yvmp309kk48zw3x72rn448hc5qgbb5nh-python3.14-insteon-frontend-home-assistant-0.7.0-dist \
  /nix/store/pgm4phgr31nn52haxkwqqif1pkbi0d5m-python3.13-insteon-frontend-home-assistant-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20mylk8rg39rvsfbgil6blajsycnlhix-python3.13-insteon-frontend-home-assistant-0.7.0 \
  /nix/store/455pqqr2bh2sqr8rc1c2y0mvbz8yfrb2-python3.14-insteon-frontend-home-assistant-0.7.0-dist \
  /nix/store/jcgx2l4qwmj02q7h88kz02b5v3147m3l-homeassistant-test-insteon-2026.10.2 \
  /nix/store/yrglg87mhv3ab0y2cji0wwzhv5h5hcsh-python3.13-insteon-frontend-home-assistant-0.7.0-dist \
  /nix/store/31ci5yjy7dr24wginxs00f835nsrjp9z-python3.14-insteon-frontend-home-assistant-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wsn5q6sjchpzvsqvzlj2vb10k1sncyvr-python3.14-insteon-frontend-home-assistant-0.7.0-dist \
  /nix/store/igs19q9394979qa6rka56kkpfx615rxv-python3.13-insteon-frontend-home-assistant-0.7.0 \
  /nix/store/pblj57pf0wkjb2vs4z5g6yx6w89x5696-python3.14-insteon-frontend-home-assistant-0.7.0 \
  /nix/store/frhcdcfxc20nwy8787p3avbf719znqfh-python3.13-insteon-frontend-home-assistant-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.insteon-frontend-home-assistant
- python314Packages.insteon-frontend-home-assistant
- tests.home-assistant-components.insteon

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.insteon-frontend-home-assistant
- python314Packages.insteon-frontend-home-assistant
- tests.home-assistant-components.insteon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.insteon-frontend-home-assistant
- python314Packages.insteon-frontend-home-assistant
