From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: 6.0.0 -> 6.1.0
Date: Tue, 20 Oct 2026 06:55:35 +0000
Message-ID: <574733.c6285245017@nixpkgs.nixlore.dev>
In-Reply-To: <574733@nixpkgs.nixlore.dev>
References: <574733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574733#issuecomment-6285245017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574733`
Commit: [`2833ccd4a631842b5c4a8e369855241d3e9c4793`](https://github.com/NixOS/nixpkgs/commit/2833ccd4a631842b5c4a8e369855241d3e9c4793) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2833ccd4a631842b5c4a8e369855241d3e9c4793..pull/574733/head))
Merge: [`994edcae385eaa7f6cc9f25e5d36a3aefe9a7a1d`](https://github.com/NixOS/nixpkgs/commit/994edcae385eaa7f6cc9f25e5d36a3aefe9a7a1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374485905/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mcxkiwmkynqxbsdkhfs09f0fz9wxl81h-sonic-pi-5.0.0 \
  /nix/store/7i3gl03ghnjj1swrrbc7ich6hvma82q3-rtmidi-6.1.0 \
  /nix/store/fw4yf26gc394afsmydxqsgri2a9yy603-rpcs3-0.0.42-unstable-2026-08-15 \
  /nix/store/c74l9w66bxdjlqh5g55x9vianmmwbask-opn2bankeditor-1.3-unstable-2026-09-28 \
  /nix/store/b04bq7yrnzj84hd6nqcci5qldkw6nxqm-octave-11.3.0-audio-2.0.12 \
  /nix/store/blw9i12qr3c07nvfbbqll0jnrkfsgksp-famistudio-4.5.3 \
  /nix/store/wam7qfpkx3qvzsnijdr5jym3fx1zy3mb-opl3bankeditor-1.5.1-unstable-2026-09-28 \
  /nix/store/50gfhmywa94jy89p17143mf7rx9l16d9-pianobooster-1.0.0-unstable-2023-01-22 \
  /nix/store/ydcw8q1xcpr9zq4fxqg6c29ydddkgwnl-giada-1.5.0 \
  /nix/store/cr4iy0xln1dg1jhin5i5qgvpbg34hx4v-vcv-rack-2.6.6 \
  /nix/store/dizxb7ws5w40vkh9sa4h2qypwp0bp5kn-ptcollab-0.6.4.11 \
  /nix/store/bbglqk7pjj8nhv1sn2k8klfvwqj138yh-86box-6.0 \
  /nix/store/jb5kllghkhnk4y81xvbyl1755xxvm6qg-86box-6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asaramvgczz09lkh1i643b6gygn40mgq-rpcs3-0.0.42-unstable-2026-08-15 \
  /nix/store/is8v0sv0nmkxs8qc98kc4abcazlfvkzm-vcv-rack-2.6.6 \
  /nix/store/z3ard1kk49bbls13xb21qc44c7ia3n4m-opl3bankeditor-1.5.1-unstable-2026-09-28 \
  /nix/store/4ccrr575xql02q2d2ajgx9j1if4dpdmn-86box-6.0 \
  /nix/store/0vplniq5p9zvg3jxlf71dshan8jmg8a9-pianobooster-1.0.0-unstable-2023-01-22 \
  /nix/store/2n0ssa6v7n0x72kn53cjcp2k08hk7x8k-rtmidi-6.1.0 \
  /nix/store/dfg8sx4vl6civlq5yiq8rry7jm78pxny-famistudio-4.5.3 \
  /nix/store/2h1mskyh53wx1vhw90l5larvwbxcpxkc-giada-1.5.0 \
  /nix/store/dbp4mybgxmq1ys04n2nphrpimii37r0p-sonic-pi-5.0.0 \
  /nix/store/406j3dc54as0fpa6101jqnaj7cay8k3r-opn2bankeditor-1.3-unstable-2026-09-28 \
  /nix/store/y8i3ymirbcp52h701rb2rq53mxwyv5i3-octave-11.3.0-audio-2.0.12 \
  /nix/store/hi52xm1h7nd99mdcpvg9vd521nmy6lci-ptcollab-0.6.4.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sg9xvag4ry2npy7c2dgcgyq1mq5aalin-rtmidi-6.1.0
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- bambootracker
- bambootracker-qt6
- csound-qt
- furnace
- milkytracker
- polyphone
- powertabeditor
- theforceengine
- zrythm

  :white_check_mark: 13 packages built:

- famistudio
- giada
- _86box
- opl3bankeditor
- opn2bankeditor
- pianobooster
- _86box-with-roms
- ptcollab
- rtmidi
- octavePackages.audio
- vcv-rack
- rpcs3
- sonic-pi

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- bambootracker
- bambootracker-qt6
- csound-qt
- furnace
- milkytracker
- powertabeditor
- theforceengine
- zrythm

  :white_check_mark: 12 packages built:

- giada
- _86box
- famistudio
- opn2bankeditor
- opl3bankeditor
- ptcollab
- pianobooster
- rtmidi
- sonic-pi
- vcv-rack
- rpcs3
- octavePackages.audio

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- _86box
- _86box-with-roms
- bambootracker
- bambootracker-qt6
- famistudio
- furnace
- opl3bankeditor
- opn2bankeditor
- pianobooster
- powertabeditor
- ptcollab
- vcv-rack

  :white_check_mark: 1 package built:

- rtmidi
