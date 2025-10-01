From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 29 -> 31
Date: Wed, 01 Oct 2025 14:17:37 +0000
Message-ID: <447746.c3356574267@nixpkgs.nixlore.dev>
In-Reply-To: <447746@nixpkgs.nixlore.dev>
References: <447746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447746#issuecomment-3356574267
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this doesn't build due to the following error:

```
[resholve context] : invoking resholve with PWD=/nix/store/2yndqkvg89zj0s6gih81gzw785pb02vh-arch-install-scripts-31
[resholve context] RESHOLVE_LORE=/nix/store/4r2vd39prkwq67kvc7x2jwmddd1x8x48-more-binlore
[resholve context] RESHOLVE_EXECER=cannot:/nix/store/dcwmigq0xgywxi12qk929q5libk3cady-pacman-7.0.0/bin/pacman-key
[resholve context] RESHOLVE_FIX='mount umount'
[resholve context] RESHOLVE_INPUTS=/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin:/nix/store/03nvbw411p097h6yxjghc33rbcrjfb9d-gawk-5.3.2/bin:/nix/store/vlckk0vnmawq9wwh7ndkrwxlpv4h29yh-gnugrep-3.12/bin:/nix/store/pmhkmqy0vxk47r6ndh0azybhf6gs6k25-gnused-4.9/bin:/nix/store/dcwmigq0xgywxi12qk929q5libk3cady-pacman-7.0.0/bin:/nix/store/sv1i066ladvjml5g5qpnk1y7ygigiv3y-util-linux-2.41.1-bin/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/ddx7976jyll30xjbasghv9jailswprcp-bash-interactive-5.3p3/bin/bash
[resholve context] RESHOLVE_KEEP='$setup $pid_unshare $mount_unshare /nix/store/dcwmigq0xgywxi12qk929q5libk3cady-pacman-7.0.0/bin/pacman ${sd_args[@]}'
[resholve context] /nix/store/i040q3w1111k4lx83kgyy4xdciap33y7-resholve-0.10.6/bin/resholve --overwrite bin/arch-chroot bin/genfstab bin/pacstrap
    "${sd_args[@]}" -- "${args[@]}"
    ^
/nix/store/2yndqkvg89zj0s6gih81gzw785pb02vh-arch-install-scripts-31/bin/arch-chroot:214: Can't resolve dynamic command
```
