From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-unwrapped: 1.0.0.84 -> 1.0.0.85
Date: Tue, 07 Oct 2025 11:06:41 +0000
Message-ID: <449463.c3376400944@nixpkgs.nixlore.dev>
In-Reply-To: <449463@nixpkgs.nixlore.dev>
References: <449463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449463#issuecomment-3376400944
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449463`
Commit: [`05f7ad6766b16ddd0b401f6b98458353acae7642`](https://github.com/NixOS/nixpkgs/commit/05f7ad6766b16ddd0b401f6b98458353acae7642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05f7ad6766b16ddd0b401f6b98458353acae7642..pull/449463/head))
Merge: [`6e19d06f8f5852ab86fcab92d3893da31b9b0634`](https://github.com/NixOS/nixpkgs/commit/6e19d06f8f5852ab86fcab92d3893da31b9b0634)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/18310407184

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449463-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/6h7lb59rfh4vc036a53bhj1cd43284qw-arma3-unix-launcher-420 \
  /nix/store/3znvsa3sjr95jxdgqpccwv330yxqr319-itch-26.1.9 \
  /nix/store/7rzdcdyxf26a9l7bkxv5dzbg24frnj0n-kodi-steam-launcher-3.5.1 \
  /nix/store/d580r1m2g6c54qlp5q4qz6kayxchwwpn-lutris-0.5.19 \
  /nix/store/3m5rnaahj6vww3z4kbqz4mz1x6kdqgsq-minigalaxy-1.4.0 \
  /nix/store/0m1g04yk5iw1nigpprpimrvmhivwzf5z-minigalaxy-1.4.0-dist \
  /nix/store/76ynzg4fcxfwd9avfr4l4xhdky3plqif-playonlinux-4.4 \
  /nix/store/yaakdpc87mnhhf8qc9zwag612wh05wc2-steam-run \
  /nix/store/hkj1mxpa5yzazmw2syz6wk3nr1wb6vx4-steam-tui-0.3.0 \
  /nix/store/6v3yw1cbrs7iyfwxpllw9zbxadgnjz5s-steam-unwrapped-1.0.0.85 \
  /nix/store/0br0qlnchhcrw8hs3ibgzicndn23ya3p-steam-1.0.0.85 \
  /nix/store/6vzwamx75928rd4pdk47247vp82n4q68-steamcmd-20180104 \
  /nix/store/jvdyqscvvsskmvzgvpr3p3nik2ipa04v-XIVLauncher-1.2.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- rimsort

  :white_check_mark: 13 packages built:

- arma3-unix-launcher
- itch
- kodiPackages.steam-launcher
- lutris
- minigalaxy
- minigalaxy.dist
- playonlinux
- steam
- steam-run
- steam-tui
- steam-unwrapped
- steamcmd
- xivlauncher
