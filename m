From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw-x11: 1.6.1 -> 1.7.0
Date: Fri, 23 Oct 2026 14:51:09 +0000
Message-ID: <548012.c6367703514@nixpkgs.nixlore.dev>
In-Reply-To: <548012@nixpkgs.nixlore.dev>
References: <548012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548012#issuecomment-6367703514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 548012`
Commit: [`cbd5b68e4e6fa92764badb777e398d925ceff4f6`](https://github.com/NixOS/nixpkgs/commit/cbd5b68e4e6fa92764badb777e398d925ceff4f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbd5b68e4e6fa92764badb777e398d925ceff4f6..pull/548012/head))
Merge: [`7aa5b6a1e61749bfd6bddc121681b8633266702a`](https://github.com/NixOS/nixpkgs/commit/7aa5b6a1e61749bfd6bddc121681b8633266702a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39970646452/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/184i00a373vdg4zj8p9n5yb53h5k3s26-rofi-rbw-1.7.0-dist \
  /nix/store/p5nc39f46cp3n4sz4mdv4j2ydgraciym-rofi-rbw-1.7.0-dist \
  /nix/store/dd175hb3vw49llhq0cdza61yy07brazx-rofi-rbw-1.7.0 \
  /nix/store/i9hfnf9sx0ipinh675kbjdm4figx32ix-rofi-rbw-1.7.0 \
  /nix/store/vp63k18p1q6caxfpbmrh1kdsivs5bz38-rofi-rbw-1.7.0-dist \
  /nix/store/a6qvpmzmnq1sx30nq4m6hyfvf52ic0dp-rofi-rbw-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kvvafbzzpdkkpzr0mkilpw1y46k30qvq-rofi-rbw-1.7.0 \
  /nix/store/g8b3xxzynp77pbdmlhr5pavmlmdlny7g-rofi-rbw-1.7.0-dist \
  /nix/store/bacyiyi2jasb0iim6n9b4c62371n0dab-rofi-rbw-1.7.0 \
  /nix/store/0pa8gsikpds1rrs41pcbjdinrz77sraz-rofi-rbw-1.7.0-dist \
  /nix/store/89b5zbq13fh45154amli6agra0cmnlr4-rofi-rbw-1.7.0-dist \
  /nix/store/xg8ks591g809lffhdwwl6lir9pvq6f5c-rofi-rbw-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rofi-rbw
- rofi-rbw-x11
- rofi-rbw-wayland

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rofi-rbw
- rofi-rbw-x11
- rofi-rbw-wayland

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
