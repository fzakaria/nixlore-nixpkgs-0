From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.29.2 -> 1.30.0
Date: Sun, 25 Jan 2026 18:37:29 +0000
Message-ID: <467946.c3797068982@nixpkgs.nixlore.dev>
In-Reply-To: <467946@nixpkgs.nixlore.dev>
References: <467946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467946#issuecomment-3797068982
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build:
```
$ nix build github:masrlinu/nixpkgs?ref=update-libinput-staging#pkgs.libinput
error: Cannot build '/nix/store/hczf0wizajjyi2b2z5s15qd4rsqmab59-libinput-1.30.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hpklp99gd14hidpywrpjzc9c8i65la34-libinput-1.30.0
         /nix/store/qczv7xb4912k4g7ms56dr40s615plmdg-libinput-1.30.0-bin
         /nix/store/yrfyk5g7al3xp5ww90an5kl2rs77k3xz-libinput-1.30.0-dev
       Last 9 log lines:
       > Using udevCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mg8d6vshp69rlrdvbsah2c8ghrp7a8ys-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/cwpk6228nqpdnsl6c0fz65bswr4wl1mz-udev-absolute-path.patch
       > patching file meson.build
       > Hunk #1 FAILED at 100.
       > 1 out of 1 hunk FAILED -- saving rejects to file meson.build.rej
       For full logs, run:
         nix log /nix/store/hczf0wizajjyi2b2z5s15qd4rsqmab59-libinput-1.30.0.drv
```
