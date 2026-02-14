From: "yipfluoric" <yipfluoric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: add libstdc++ to runtime path
Date: Sat, 14 Feb 2026 22:14:50 +0000
Message-ID: <490307.c3902648623@nixpkgs.nixlore.dev>
In-Reply-To: <490307@nixpkgs.nixlore.dev>
References: <490307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490307#issuecomment-3902648623
X-GitHub-Login: yipfluoric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> master master | 1 ❱ git log --oneline | head -1
> c16448071795 switch-to-configuration-ng: use libsystemd in place of calling systemd-escape (#490184)
> master master | 141 0 ❱ nix-build -A equibop
> /nix/store/yqs9ckwvcfs6ab844phz2rsy51qz6c1i-equibop-3.1.8
> master master 2.8s ❱ ./result/bin/equibop
> Equibop v3.1.8
> Enabled Chromium features: WaylandWindowDecorations, AcceleratedVideoEncoder, AcceleratedVideoDecoder, AcceleratedVideoDecodeLinuxGL, AcceleratedVideoDecodeLinuxZeroCopyGL
> Disabled Chromium features: WinRetrieveSuggestionsOnlyOnDemand, HardwareMediaKeyHandling, MediaSessionService
> [arRPC] arRPC-Bun v1.3.4
> [arRPC > bridge] listening on 1337
> [arRPC > websocket] listening on 6463
> [arRPC > ipc] listening at /run/user/1000/discord-ipc-0
> [arRPC > process] started
> [arRPC > process] loaded detectable_fixes.json with 4 entries
> [arRPC > process] built executable index with 11169 keys
> [arRPC > process] database loaded with 21304 entries
> [arRPC > bridge] client connected
> ```
> 
> could you try again after pulling the latest changes in master branch?

There is a chance this may be related to the desktop. I notice this bug on MangoWC and Niri, but using KDE in the past has had the tray menu. would not be surprised if KDE and Gnome, has some trickery that makes this not error out.
