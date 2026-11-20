From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcstatus: 14.2.0 -> 15.0.1
Date: Fri, 20 Nov 2026 21:46:05 +0000
Message-ID: <590681.c7051382138@nixpkgs.nixlore.dev>
In-Reply-To: <590681@nixpkgs.nixlore.dev>
References: <590681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590681#issuecomment-7051382138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590681`
Commit: [`fa1c5759e8b6546ac49f9210684c177d3bbf0554`](https://github.com/NixOS/nixpkgs/commit/fa1c5759e8b6546ac49f9210684c177d3bbf0554) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa1c5759e8b6546ac49f9210684c177d3bbf0554..pull/590681/head))
Merge: [`6decbdb54d96ecd1dbb50f2c680917a92dc2cd23`](https://github.com/NixOS/nixpkgs/commit/6decbdb54d96ecd1dbb50f2c680917a92dc2cd23)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44822146838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8db5fnjp0vdxbrh47d2aqsmkas6jbmn-python3.14-mcstatus-15.0.0-dist \
  /nix/store/2rr93idhcmkwi7232izh8vvj5d809np5-python3.14-mcstatus-15.0.0 \
  /nix/store/456x28dh4dz0pvw6hhccklv42mplrljp-python3.14-mcstatus-15.0.0-dist \
  /nix/store/40ixs9fq6q3r8facyd254nzanpas80av-python3.14-mcstatus-15.0.0 \
  /nix/store/0snxjrrmw1a3idyw9cly5d1w8g93b2dc-homeassistant-test-minecraft_server-2026.11.2 \
  /nix/store/n9fjj4pygm8hjnsq32ll763m3kmd5z2m-python3.13-mcstatus-15.0.0 \
  /nix/store/m1n0f484x5sxyx8p8wirw4dv820rwfp7-python3.13-mcstatus-15.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hy03vvfh7rgs799k6czrx575y8k0gxyg-python3.14-mcstatus-15.0.0 \
  /nix/store/h3szafwqy83gjgplkd8190kaicrmgb8i-python3.14-mcstatus-15.0.0 \
  /nix/store/gpkgxvhn3xfr59jn3cnghkl1iylgj9pf-python3.14-mcstatus-15.0.0-dist \
  /nix/store/zj203raq37cy39mf104r1mpmc68qmkzg-python3.13-mcstatus-15.0.0 \
  /nix/store/1pfh2gikhiicqj02npzla2jxn9j79k55-python3.14-mcstatus-15.0.0-dist \
  /nix/store/gc6hbg3ik39vi4m3kcykbdmk71lp6h05-homeassistant-test-minecraft_server-2026.11.2 \
  /nix/store/3ra93sjb5fci8jx3sdmlps84vl5gr0g9-python3.13-mcstatus-15.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84wp1z1adly0zp8i3d2wjvvmqa7qmnxv-python3.14-mcstatus-15.0.0-dist \
  /nix/store/1f495bkqwq4kl0gr04rwfi1c7a73m01y-python3.13-mcstatus-15.0.0-dist \
  /nix/store/1rq5jmy8ibvbr8gfqcwhjfb67q53ynig-python3.14-mcstatus-15.0.0-dist \
  /nix/store/81d0fmdhpbm65gyrs9n2sivcap4jkjyc-python3.14-mcstatus-15.0.0 \
  /nix/store/2rs2kifl3zn2jinkxk39ifax3pnc7yvy-python3.13-mcstatus-15.0.0 \
  /nix/store/25jsg3clpkala7yc7cnszmk6gsdk0r7v-python3.14-mcstatus-15.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mcstatus
- python314Packages.mcstatus
- mcstatus
- tests.home-assistant-components.minecraft_server

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mcstatus
- python313Packages.mcstatus
- python314Packages.mcstatus
- tests.home-assistant-components.minecraft_server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- mcstatus
- python313Packages.mcstatus
- python314Packages.mcstatus
