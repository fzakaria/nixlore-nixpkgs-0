From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipe-viewer: 0.5.8 -> 0.6.0
Date: Tue, 03 Nov 2026 09:57:07 +0000
Message-ID: <581433.c6600559814@nixpkgs.nixlore.dev>
In-Reply-To: <581433@nixpkgs.nixlore.dev>
References: <581433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581433#issuecomment-6600559814
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581433`
Commit: [`a3b215c2bd265465729adb42214ff80f21f1a61b`](https://github.com/NixOS/nixpkgs/commit/a3b215c2bd265465729adb42214ff80f21f1a61b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3b215c2bd265465729adb42214ff80f21f1a61b..pull/581433/head))
Merge: [`765ddebb38a922418324a55fa921dac0d58caf9b`](https://github.com/NixOS/nixpkgs/commit/765ddebb38a922418324a55fa921dac0d58caf9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41613264881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sinq51h6xag564v56ihk0lp5xkr8mk41-perl5.42.3-pipe-viewer-0.5.9-devdoc \
  /nix/store/60gpgxpfnffv3zafddnb8n2dcmrlscrj-perl5.42.3-pipe-viewer-0.5.9-devdoc \
  /nix/store/ypw5yfmifgw9jk31a20lhjzpjy5yy0b7-perl5.42.3-pipe-viewer-0.5.9 \
  /nix/store/jag1yrnxi12ya4m25816jddg8hpmy61g-perl5.42.3-pipe-viewer-0.5.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6k7cqd550vxwcsj050y5d3jxll2darl2-perl5.42.3-pipe-viewer-0.5.9-devdoc \
  /nix/store/hqb1m2gj8hwk755y1yml9hy0n49w8xg4-perl5.42.3-pipe-viewer-0.5.9 \
  /nix/store/rlhxa1g7zhabbslzpmbscvslralznq4l-perl5.42.3-pipe-viewer-0.5.9 \
  /nix/store/cl4r4z5mv3cz4yh8238ca548ygmbjhrg-perl5.42.3-pipe-viewer-0.5.9-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z24x93rfwsyxvfh2a88qy9gs3lx4xdki-perl5.42.3-pipe-viewer-0.5.9 \
  /nix/store/k65p1gnhg7zvxm9s5sngx1gxai81axdv-perl5.42.3-pipe-viewer-0.5.9-devdoc \
  /nix/store/bl8bh5idjl1mrpc5c516k9jvk9wdqja3-perl5.42.3-pipe-viewer-0.5.9 \
  /nix/store/j864g4w3kybn598xgql42fx7l02phpkr-perl5.42.3-pipe-viewer-0.5.9-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pipe-viewer
- gtk-pipe-viewer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pipe-viewer
- gtk-pipe-viewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gtk-pipe-viewer
- pipe-viewer
