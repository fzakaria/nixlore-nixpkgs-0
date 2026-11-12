From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-alertmanager: 0.34.2 -> 0.35.0
Date: Thu, 12 Nov 2026 19:08:55 +0000
Message-ID: <586825.c6833286461@nixpkgs.nixlore.dev>
In-Reply-To: <586825@nixpkgs.nixlore.dev>
References: <586825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586825#issuecomment-6833286461
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586825`
Commit: [`81b927ed39a6686f46d15b90cd40db28da083a23`](https://github.com/NixOS/nixpkgs/commit/81b927ed39a6686f46d15b90cd40db28da083a23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81b927ed39a6686f46d15b90cd40db28da083a23..pull/586825/head))
Merge: [`d3b3aaf46e6203052b83c01b04ab1b3ffde82989`](https://github.com/NixOS/nixpkgs/commit/d3b3aaf46e6203052b83c01b04ab1b3ffde82989)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43285447590/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9z17ilf6s14pmzfhq1p924dxjdyngrp4-prometheus-xmpp-alerts-0.6.0 \
  /nix/store/3nx7s571s9ngh5ilssvccwvajvi4k6sj-prometheus-xmpp-alerts-0.6.0-dist \
  /nix/store/7yk976xwsjab8l75mysfiib89460d881-alertmanager-0.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9m7nby7qxhf6b3ri1mnamrnls4cy5n7-prometheus-xmpp-alerts-0.6.0 \
  /nix/store/rhgcfppmqvlpfm7pqqh8fbqh0zpq5966-alertmanager-0.35.0 \
  /nix/store/593yy5ana4qzmbqrl7vp6jfdgszz434m-prometheus-xmpp-alerts-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7b77sa86sp5c763mbb9lkbq151kskdan-prometheus-xmpp-alerts-0.6.0-dist \
  /nix/store/sq4zdh2jrp5hyp5bali5dqz2k91wy0sr-alertmanager-0.35.0 \
  /nix/store/bcq3fxrag0ad765xjd7cc3g0glvaglqy-prometheus-xmpp-alerts-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- prometheus-alertmanager
- prometheus-xmpp-alerts
