From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Tue, 28 Apr 2026 09:16:55 +0000
Message-ID: <486972.c4333910765@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-4333910765
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NooNameR Not sure how to get this merged — this is my first PR in Nixpkgs and it seems like I need a maintainer to merge it?

try running: `nixpkgs-review pr 486972`
```
source> building '/nix/store/bybj7lrg8lj2vp4fa3m7lbhlbg1cjxxq-source.drv'
copying path '/nix/store/gfj0swayhqm02nidsvh6692gp0kk23g0-python3.13-yq-3.4.3' from 'https://cache.nixos.org'
copying path '/nix/store/4qh7cfhq3casa8z3304yfvfj1zr1jlzc-perl5.42.0-IPC-Run-20231003.0' from 'https://cache.nixos.org'
source> structuredAttrs is enabled
source>
source> trying https://github.com/connorgallopo/Tracearr/archive/refs/tags/v1.4.27.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
copying path '/nix/store/86y4832if8pxlw069mmflik0lxgfy06v-perl-5.42.0-env' from 'https://cache.nixos.org'
copying path '/nix/store/r0b2dc6b101wrpsyy4rg95dbxqqh6mdw-moreutils-0.70' from 'https://cache.nixos.org'
turbo> building '/nix/store/h6n8am1yjx48h7665j1y5ap0k5pgc2q7-turbo-2.9.6.drv'
source> 100 44.85M   0 44.85M   0      0  7.67M      0           00:05          8.13M
source> unpacking source archive /nix/var/nix/builds/nix-94347-42052533/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/bybj7lrg8lj2vp4fa3m7lbhlbg1cjxxq-source.drv':
         specified: sha256-KE/kMB620+Eksq21uaqzEeoQVIlJN2cEEkJVh9/ccBE=
            got:    sha256-AIybXQFRrD5H5aF77ykL0xpYs/UftAAJVyo84LTdTdw=
error: Cannot build '/nix/store/bhripchk2qfdk1rxwkbs2gfmg7xjcgsk-tracearr-pnpm-deps.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x277w4x9gqv2dvjknliafgpmwdf21pvr-tracearr-pnpm-deps
error: Build failed due to failed dependency
error: Cannot build '/nix/store/r6vyrnnhwq1jxfq3iy46xpj9b5d2jnib-tracearr-1.4.27.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/8xrlb5lalq1sk3vw0rpb5izxkix9zbs8-tracearr-1.4.27
error: Cannot build '/nix/store/410xlk1g73wj0nb2nd3v6ip2dp648568-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mylx8kdj8vk0vwy4k9mjrajfznwn8my2-review-shell
┏━ 5 Errors:
┃ error: Cannot build '/nix/store/410xlk1g73wj0nb2nd3v6ip2dp648568-review-shell.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/mylx8kdj8vk0vwy4k9mjrajfznwn8my2-review-shell
┃ error: Cannot build '/nix/store/r6vyrnnhwq1jxfq3iy46xpj9b5d2jnib-tracearr-1.4.27.drv'.
┃        Reason: 2 dependencies failed.
┃        Output paths:
┃          /nix/store/8xrlb5lalq1sk3vw0rpb5izxkix9zbs8-tracearr-1.4.27
┃ error: Build failed due to failed dependency
┃ error: Cannot build '/nix/store/bhripchk2qfdk1rxwkbs2gfmg7xjcgsk-tracearr-pnpm-deps.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/x277w4x9gqv2dvjknliafgpmwdf21pvr-tracearr-pnpm-deps
┃ error: hash mismatch in fixed-output derivation '/nix/store/bybj7lrg8lj2vp4fa3m7lbhlbg1cjxxq-source.drv':
┃          specified: sha256-KE/kMB620+Eksq21uaqzEeoQVIlJN2cEEkJVh9/ccBE=
┃             got:    sha256-AIybXQFRrD5H5aF77ykL0xpYs/UftAAJVyo84LTdTdw=
┣━ Dependency Graph:
```
