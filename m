From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.20.4 -> 1.22.4
Date: Sun, 14 Jun 2026 01:18:24 +0000
Message-ID: <531507.c4700321221@nixpkgs.nixlore.dev>
In-Reply-To: <531507@nixpkgs.nixlore.dev>
References: <531507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531507#issuecomment-4700321221
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you show what the logs look like when you try to run winetricks?
```
Faugus Launcher 1.22.4

=== GLOBAL ENVIRONMENT VARIABLES ===
PROTON_FSR4_RDNA3_UPGRADE=1

=== ENVIRONMENT VARIABLES ===
DRI_PRIME=1
GAMEID=winetricks-gui
PROTONPATH=Proton-CachyOS Latest
PROTON_BATTLEYE_RUNTIME=/home/justin/.config/faugus-launcher/components/be
PROTON_EAC_RUNTIME=/home/justin/.config/faugus-launcher/components/eac
PROTON_ENABLE_WAYLAND=1
STORE=none

=== UMU-LAUNCHER COMMAND ===
/nix/store/ya6s37acdh037yzqy20zf69l8myvnwj8-umu-launcher-1.4.0/bin/umu-run ''
```

Also try forming the command in the terminal outside of faugus and see if it runs?
