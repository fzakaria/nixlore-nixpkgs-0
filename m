From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.12.0 -> 3.0.2
Date: Sun, 16 Aug 2026 00:03:55 +0000
Message-ID: <553156.r4944987938@nixpkgs.nixlore.dev>
In-Reply-To: <553156@nixpkgs.nixlore.dev>
References: <553156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553156#pullrequestreview-4944987938
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good! Thanks!
```
╭╴❄️ bsh
├keenan in .../.cache/nixpkgs-review/pr-553156 via ❄️  impure (review-shell)
╰⮞ singe johnnyrock  -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse

Missing: /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.zip
Will attempt to load from 'roms' folder...

No Zip found will attempt to run from unpacked LUA

[version] Hypseus Singe: v3.0.1
[console] Setting alternate home dir: /home/keenan/.hypseus
2026-08-15 19:01:32.155 INFO  [123823] [reset_logfile@337] Version v3.0.1
2026-08-15 19:01:32.155 INFO  [123823] [reset_logfile@341] Command line: /nix/store/vxjqjmzcb6r8g542jg0wja6mflbjj22b-hypseus-singe-3.0.1/bin/hypseus.bin singe vldp -framefile /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.singe -homedir /home/keenan/.hypseus -datadir /home/keenan/.hypseus -fullscreen -volume_nonvldp 5 -volume_vldp 20
2026-08-15 19:01:32.155 INFO  [123823] [reset_logfile@342] CPU : AMD || Mem : 63872 megs
2026-08-15 19:01:32.159 INFO  [123823] [reset_logfile@343] OS : Linux 7.1.6-cachyos-lto || Video : Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/790
2026-08-15 19:01:32.678 INFO  [123823] [reset_logfile@344] RGB2YUV Function: C
2026-08-15 19:01:32.678 INFO  [123823] [reset_logfile@350] Line Blending Function: C
2026-08-15 19:01:32.678 INFO  [123823] [reset_logfile@357] Audio Mixing Function: C
2026-08-15 19:01:32.691 INFO  [123823] [SDL_input_init@1117] No joysticks detected
2026-08-15 19:01:32.692 WARN  [123823] [CFG_Keys@731] [MOUSE] section missing in hypinput.ini
2026-08-15 19:01:36.132 INFO  [123823] [video::notify_stats@2709] Viewport Stats:|w:640x480|v:640x480|o:320x240|l:2560x1440|o
2026-08-15 19:01:37.133 INFO  [123823] [ldp_vldp::read_frame_conversions@1039] Framefile parse succeeded. Video/Audio directory is: /home/keenan/.hypseus/singe/johnnyrock/./
2026-08-15 19:01:37.135 INFO  [123823] [process_event@1536] Relative mouse mode enabled, mouse is now captured.
2026-08-15 19:01:37.155 INFO  [123823] [printline@95] Starting Singe version: 3.0.1
2026-08-15 19:01:37.212 INFO  [123823] [printline@95] SINGE: Singe version compatible with ratio adjustment.
2026-08-15 19:01:37.378 INFO  [123823] [video::notify_stats@2709] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:2560x1440|o
2026-08-15 19:01:40.164 INFO  [123823] [printline@95] SINGE: Playing CDROM version 1.0b
```
## :white_check_mark: `nixpkgs-review` result for [#553156](https://github.com/NixOS/nixpkgs/pull/553156)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553156`
Commit: [`35a469f20b6eca3a3afaf7e87082337f9cc4adc7`](https://github.com/NixOS/nixpkgs/commit/35a469f20b6eca3a3afaf7e87082337f9cc4adc7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35a469f20b6eca3a3afaf7e87082337f9cc4adc7..pull/553156/head))
Merge: [`b678966c7ff0d437d17715145f9c1f44ad3c09f7`](https://github.com/NixOS/nixpkgs/commit/b678966c7ff0d437d17715145f9c1f44ad3c09f7)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/31916049772/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hypseus-singe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hypseus-singe

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hypseus-singe

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
