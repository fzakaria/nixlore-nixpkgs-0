From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyprland-monitors: 0.9.0 -> 0.9.2
Date: Wed, 18 Nov 2026 18:27:42 +0000
Message-ID: <589781.c6987734654@nixpkgs.nixlore.dev>
In-Reply-To: <589781@nixpkgs.nixlore.dev>
References: <589781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589781#issuecomment-6987734654
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589781`
Commit: [`6956c1040b867566dc6729d349f8533f55a0631b`](https://github.com/NixOS/nixpkgs/commit/6956c1040b867566dc6729d349f8533f55a0631b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6956c1040b867566dc6729d349f8533f55a0631b..pull/589781/head))
Merge: [`5ee468c213bc1c23edf5cee1894ccdf1bbd389c4`](https://github.com/NixOS/nixpkgs/commit/5ee468c213bc1c23edf5cee1894ccdf1bbd389c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44369625296/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p14p0k4pbfh8ssb1s6ddrmrd1524wrjw-python3.13-hyprland-state-0.4.7 \
  /nix/store/mpv5rw1w72igbx4wqyhdqp8ysjh4gbra-hyprmod-0.4.0-dist \
  /nix/store/7vipjb7f0yk608xpqsagkx0rmw3nx8hf-python3.13-hyprland-state-0.4.7-dist \
  /nix/store/rp0k2da3z37zasdg4n5h8ai8wknbfkxz-python3.14-hyprland-state-0.4.7-dist \
  /nix/store/mm8k2m8161n6483drgbl85y5pma0pczj-python3.14-hyprland-state-0.4.7 \
  /nix/store/yk7d5bbcdjal77kkn1jn676ajh8alswx-python3.14-hyprland-monitors-0.9.2 \
  /nix/store/wsg7i25rc9ng1shbdp0m6jbdqipww05c-python3.13-hyprland-monitors-0.9.2 \
  /nix/store/p3jj5nm9z60xp9ymyvy83r5lzjz2m4b8-python3.14-hyprland-monitors-0.9.2-dist \
  /nix/store/lvls07fqda2fny5y1bc3an6psirf6hfv-hyprmod-0.4.0 \
  /nix/store/k2687xdzvh8yicfg3f3bhc1lpzkicrxl-python3.13-hyprland-monitors-0.9.2-dist
```
---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.hyprland-monitors
- python314Packages.hyprland-monitors
- python313Packages.hyprland-state
- python314Packages.hyprland-state
- hyprmod
