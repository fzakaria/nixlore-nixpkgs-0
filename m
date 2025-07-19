From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar: 4.20.3 -> 4.20.4
Date: Sat, 19 Jul 2025 21:13:14 +0000
Message-ID: <426700.c3092575133@nixpkgs.nixlore.dev>
In-Reply-To: <426700@nixpkgs.nixlore.dev>
References: <426700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426700#issuecomment-3092575133
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426700`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16392763010

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426700-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/yl3xqhqr5ima7pyhaxakzcazwa3xkhqd-thunar-archive-plugin-0.6.0 \
  /nix/store/4j69yjrvs38m057xllria9ckc6y1ajhc-thunar-dropbox-0.3.2 \
  /nix/store/99wvxadql6n51iys9z62qm4q3h1ap5f6-thunar-media-tags-plugin-0.6.0 \
  /nix/store/mhwzz0vqjsm0fip2ncs0kg1znlmbcbgn-thunar-vcs-plugin-0.4.0 \
  /nix/store/wysir0mkpv07h2ilps9hj096pgpv3pny-thunar-4.20.4 \
  /nix/store/kkzj7qlcgl4p5x0vhwhxj547ygj3fgl3-thunar-4.20.4-dev \
  /nix/store/b3n2jhc07rdd232jbwbi1bwgdw1a6zzh-xfce4-screensaver-4.20.0 \
  /nix/store/1zkr3z3q0byk14vb9mmljlgwyj596ri0-xfdesktop-4.20.1 \
  /nix/store/jah330f2plqpwcf08654475v3h0im31g-xfdesktop-4.20.1-dev
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426700-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/q56jbjncxhqghfbxc4vvf4k6gz74xyjj-thunar-4.20.4 \
  /nix/store/gngl0g3xpmszqm17rfcy3ya8rlrixjfx-thunar-archive-plugin-0.6.0 \
  /nix/store/8xqcdkappjrjakslnq9bf92wy5zijxj7-thunar-dropbox-0.3.2 \
  /nix/store/q3w4ijmmvra4bcrxdi89l0dnsk26k8x1-thunar-media-tags-plugin-0.6.0 \
  /nix/store/vkvx8xmkl02nnp7h9q1lphf9s8vpg4gn-thunar-vcs-plugin-0.4.0 \
  /nix/store/nbbhk6q5m60z04hlzl334kr4zy4n2vss-thunar-4.20.4-dev \
  /nix/store/5pq7ws5w5c22ys2j2rwlhfnw5yhk577c-xfce4-screensaver-4.20.0 \
  /nix/store/kp8lms4n4amisqgkpaz0224gvwzgw2im-xfdesktop-4.20.1 \
  /nix/store/xpzl9asmwhpg108dqcl8yhlc6azmi37a-xfdesktop-4.20.1-dev
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- xfce.thunar (xfce.thunar-unwrapped)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-media-tags-plugin
- xfce.thunar.dev (xfce.thunar-unwrapped.dev)
- xfce.thunar-vcs-plugin
- xfce.xfce4-screensaver
- xfce.xfdesktop
- xfce.xfdesktop.dev

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- xfce.thunar (xfce.thunar-unwrapped)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-media-tags-plugin
- xfce.thunar.dev (xfce.thunar-unwrapped.dev)
- xfce.thunar-vcs-plugin
- xfce.xfce4-screensaver
- xfce.xfdesktop
- xfce.xfdesktop.dev

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
