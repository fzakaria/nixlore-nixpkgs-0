From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telethon: 1.42.0 -> 1.44.0
Date: Sat, 18 Jul 2026 06:42:51 +0000
Message-ID: <541682.c5010277159@nixpkgs.nixlore.dev>
In-Reply-To: <541682@nixpkgs.nixlore.dev>
References: <541682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541682#issuecomment-5010277159
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 541682`
Commit: [`e3c041bc208ef4a801aea7e14104779537b89306`](https://github.com/NixOS/nixpkgs/commit/e3c041bc208ef4a801aea7e14104779537b89306) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3c041bc208ef4a801aea7e14104779537b89306..pull/541682/head))
Merge: [`49f561bbb36f388f2147f270fdf835bce4e7a994`](https://github.com/NixOS/nixpkgs/commit/49f561bbb36f388f2147f270fdf835bce4e7a994)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/29634317363/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/b1179valgc11wwigai2kn500r5w1rs0d-tg-archive-1.3.1 \
  /nix/store/p5gc94nwljkzks5x1i6k8b20sl01arhx-python3.14-telethon-1.44.0 \
  /nix/store/cqp46bxmg8m5y463dk58pfyvvvnajiaa-tgeraser-1.6.2-dist \
  /nix/store/rc6i8xshzj559qmanwwvi3ii1a23kczk-tgeraser-1.6.2 \
  /nix/store/m8zpgiwf2ci50ixi66g3lvmi5hdv19d6-tg-archive-1.3.1-dist \
  /nix/store/ggxhlphqqxkfnymmb9wh4a19fvx9nv6a-python3.13-telethon-1.44.0-dist \
  /nix/store/7bh1gm3p2c8lhj6dm98y3vk6d65cw51b-python3.13-telethon-1.44.0 \
  /nix/store/ikybd9zkn13rlifr005kcd6scz61xaa4-python3.14-telethon-1.44.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/lkpqnwqbrrg0g6xxaa6bq1b076xnlyxl-python3.14-telethon-1.44.0-dist \
  /nix/store/1q1vlxvh5qbb3ym6q4b99s1zs8zixkwh-tg-archive-1.3.1 \
  /nix/store/cqw0zq0j0jrv11vbi2wm8lv71j9xy9gd-python3.14-telethon-1.44.0 \
  /nix/store/d1jjvkh3lpdbmlrmbk17qacy6zrb4zwq-python3.13-telethon-1.44.0-dist \
  /nix/store/k94zb30hrbj6wyyzkmrzzmnj8pp6l9vd-tgeraser-1.6.2 \
  /nix/store/7d7lryhsqm6al95c2n2w656migs1xnfr-python3.13-telethon-1.44.0 \
  /nix/store/gnf9avzvjym8df5d2v2125dwc6p6wqp0-tg-archive-1.3.1-dist \
  /nix/store/j9y4hi3w2424hlhhp8yb6cyvs3brc9wl-tgeraser-1.6.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/ayfx0w2r1nbykxhpgrjry43048rql7bb-tg-archive-1.3.1 \
  /nix/store/5b0cf0pj7kjbx998vfsmfj8bkzvkcl2z-tg-archive-1.3.1-dist \
  /nix/store/w4gdfi17bycxrbb5zhx22g0iw4jc7al8-python3.13-telethon-1.44.0 \
  /nix/store/g17fa0kjz3mcq1jqcvgqg8jh8vhbaswq-tgeraser-1.6.2 \
  /nix/store/9mqpdby8i3hkylqzvv2405c0nbzqp54m-python3.14-telethon-1.44.0 \
  /nix/store/jq9aayspc5k5i3zxnacsb0rcfy41pgrk-python3.14-telethon-1.44.0-dist \
  /nix/store/7wrhzqq1fxallzk787yszpwpik3yanjh-python3.13-telethon-1.44.0-dist \
  /nix/store/ikwhdvwwzfh2cy2anbm2vq9rcd3xhf3l-tgeraser-1.6.2-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-telegram

  :white_check_mark: 4 packages built:

- python313Packages.telethon
- python314Packages.telethon
- tg-archive
- tgeraser

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-telegram

  :white_check_mark: 4 packages built:

- python313Packages.telethon
- python314Packages.telethon
- tg-archive
- tgeraser

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.telethon
- python314Packages.telethon
- tg-archive
- tgeraser
