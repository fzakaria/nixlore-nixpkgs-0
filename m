From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-workspaces: 2.0.4 -> 3.0.0
Date: Wed, 11 Nov 2026 11:06:30 +0000
Message-ID: <585804.c6794158608@nixpkgs.nixlore.dev>
In-Reply-To: <585804@nixpkgs.nixlore.dev>
References: <585804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585804#issuecomment-6794158608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585804`
Commit: [`f03ba63d5163b3300ba8fe03eb26679f9a94670c`](https://github.com/NixOS/nixpkgs/commit/f03ba63d5163b3300ba8fe03eb26679f9a94670c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f03ba63d5163b3300ba8fe03eb26679f9a94670c..pull/585804/head))
Merge: [`a65207548172a52d17cedb4f126d24dc6f75d221`](https://github.com/NixOS/nixpkgs/commit/a65207548172a52d17cedb4f126d24dc6f75d221)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008594889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqp13031c5kh69ya95d4cc0gb9i6lpmq-hyprland-workspaces-3.0.0 \
  /nix/store/gqiwfj3mbfay2ddnwyynwyj62v0c86sl-hyprland-workspaces-tui-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crwivcad4h85cp91k8065kxih9b3f80i-hyprland-workspaces-tui-1.2.0 \
  /nix/store/w03nfwbljxgr8ni0jwx5zs7m2id1c4nr-hyprland-workspaces-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hyprland-workspaces
- hyprland-workspaces-tui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hyprland-workspaces
- hyprland-workspaces-tui
