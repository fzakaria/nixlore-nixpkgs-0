From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyprland-schema: 0.7.2 -> 0.8.2
Date: Sat, 07 Nov 2026 07:15:10 +0000
Message-ID: <583890.c6703802462@nixpkgs.nixlore.dev>
In-Reply-To: <583890@nixpkgs.nixlore.dev>
References: <583890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583890#issuecomment-6703802462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583890`
Commit: [`5c35bcacf3f1798d49bfdab93fff52d68508a4d4`](https://github.com/NixOS/nixpkgs/commit/5c35bcacf3f1798d49bfdab93fff52d68508a4d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c35bcacf3f1798d49bfdab93fff52d68508a4d4..pull/583890/head))
Merge: [`d9b090f768de31ad9bd6d15dc6086eef2d37b481`](https://github.com/NixOS/nixpkgs/commit/d9b090f768de31ad9bd6d15dc6086eef2d37b481)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350292460/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfbkw996zjhgsv4n1b9h5qs6l9ni4545-python3.13-hyprland-schema-0.8.1-dist \
  /nix/store/42yi9arlc4w3arrij72znks4y2fx1avy-python3.13-hyprland-schema-0.8.1 \
  /nix/store/kgj2z0z564njpflh3gv0mq7kf72jjrbi-python3.14-hyprland-schema-0.8.1-dist \
  /nix/store/3myjgh3rxy6cj0bgwqjpndr7b12b4ijq-python3.13-hyprland-state-0.4.7-dist \
  /nix/store/cjb1xv6wc1kng4qwdlvfhwv18xd12xg0-python3.13-hyprland-state-0.4.7 \
  /nix/store/wbsgb51crd61l11fnd4fa85m35ni6ipg-python3.14-hyprland-state-0.4.7 \
  /nix/store/8n92f4zzghgc39l2gfsipiqbpyryzbrd-python3.14-hyprland-state-0.4.7-dist \
  /nix/store/0ij1y2kr8w627wzipnwfcglb82yaypxq-python3.14-hyprland-schema-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkykqkwb3162qgla4sflgfd9azxrvxb7-python3.14-hyprland-schema-0.8.1 \
  /nix/store/0cd4mvl3vg2ksfxsm0v4lxc2fnv7zmq1-python3.14-hyprland-state-0.4.7 \
  /nix/store/8c4j986i8nxag0f89kin6shjp5qwmgv4-python3.14-hyprland-schema-0.8.1-dist \
  /nix/store/dfp7rp6hsikyacidi1ygllwr5jnx1q3n-python3.14-hyprland-state-0.4.7-dist \
  /nix/store/p1qvpshqgs3kayhvxhhl7i7bb49bnkw8-python3.13-hyprland-state-0.4.7-dist \
  /nix/store/dfgk9kz88s7kkmzxvffs1zkqvmxi0cv8-python3.13-hyprland-state-0.4.7 \
  /nix/store/2jn4lwbi226k1v7wrrxg324fayh935sp-python3.13-hyprland-schema-0.8.1 \
  /nix/store/mi0rghd3mvz1wxkcs5h0hzd09mg47kxb-python3.13-hyprland-schema-0.8.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprmod

  :white_check_mark: 4 packages built:

- python313Packages.hyprland-schema
- python314Packages.hyprland-schema
- python314Packages.hyprland-state
- python313Packages.hyprland-state

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprmod

  :white_check_mark: 4 packages built:

- python313Packages.hyprland-schema
- python314Packages.hyprland-schema
- python313Packages.hyprland-state
- python314Packages.hyprland-state
