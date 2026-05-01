From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.11.7 -> 2.12.0
Date: Fri, 01 May 2026 16:13:02 +0000
Message-ID: <515489.r4212040884@nixpkgs.nixlore.dev>
In-Reply-To: <515489@nixpkgs.nixlore.dev>
References: <515489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515489#pullrequestreview-4212040884
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for continuing to maintain the package! I'll probably add myself as maintainer at some point soon.

``` bash
╭╴❄️ bsh
├keenan in .../.cache/nixpkgs-review/pr-515489 via ❄️  impure (review-shell) 7s
╰⮞ singe johnnyrock  -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse

Missing: /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.zip
Will attempt to load from 'roms' folder...

No Zip found will attempt to run from unpacked LUA

[version] Hypseus Singe: v2.12.0
[console] Setting alternate home dir: /home/keenan/.hypseus
[console] Setting sound buffer size to 2048
2026-05-01 11:09:56.824 INFO  [749870] [reset_logfile@350] Version v2.12.0
2026-05-01 11:09:56.824 INFO  [749870] [reset_logfile@354] Command line: /nix/store/hy38fvjhjy0dhixm468frh3qvdxv9xpi-hypseus-singe-2.12.0/bin/hypseus.bin singe vldp -framefile /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.singe -homedir /home/keenan/.hypseus -datadir /home/keenan/.hypseus -fullscreen -sound_buffer 2048 -volume_nonvldp 5 -volume_vldp 20
2026-05-01 11:09:56.824 INFO  [749870] [reset_logfile@355] CPU : AMD || Mem : 63872 megs
2026-05-01 11:09:56.828 INFO  [749870] [reset_logfile@356] OS : Linux 7.0.1-cachyos-lto || Video : Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/790
2026-05-01 11:09:57.341 INFO  [749870] [reset_logfile@357] RGB2YUV Function: C
2026-05-01 11:09:57.341 INFO  [749870] [reset_logfile@363] Line Blending Function: C
2026-05-01 11:09:57.341 INFO  [749870] [reset_logfile@370] Audio Mixing Function: C
2026-05-01 11:09:57.632 INFO  [749870] [SDL_input_init@738] No joysticks detected
2026-05-01 11:10:01.088 INFO  [749870] [video::notify_stats@2441] Viewport Stats:|w:640x480|v:640x480|o:320x240|l:2560x1440|o
2026-05-01 11:10:02.088 INFO  [749870] [ldp_vldp::read_frame_conversions@1039] Framefile parse succeeded. Video/Audio directory is: /home/keenan/.hypseus/singe/johnnyrock/./
2026-05-01 11:10:02.108 INFO  [749870] [printline@95] Starting Singe version: 1.90.6
2026-05-01 11:10:02.158 INFO  [749870] [printline@95] SINGE: Singe version compatible with ratio adjustment.
2026-05-01 11:10:02.322 INFO  [749870] [video::notify_stats@2441] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:2560x1440|o
2026-05-01 11:10:05.121 INFO  [749870] [printline@95] SINGE: Playing CDROM version 1.0b
```

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
