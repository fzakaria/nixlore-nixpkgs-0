From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.11.5 -> 2.11.6
Date: Sat, 02 Aug 2025 00:39:14 +0000
Message-ID: <430133.r3080811263@nixpkgs.nixlore.dev>
In-Reply-To: <430133@nixpkgs.nixlore.dev>
References: <430133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430133#pullrequestreview-3080811263
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Had to move my local files from `~/.daphne` to `~/.hypseus` (and also download the hypseus-singe repo files again).
```
┌───────────────────>
│keenan in .cache/nixpkgs-review/pr-430133 via ❄️  impure (review-shell)
❄️ bsh ›
└─>singe johnnyrock  -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse
[version] Hypseus Singe: v2.11.6
[console] Setting alternate home dir: /home/keenan/.hypseus
[console] Setting sound buffer size to 2048
2025-08-01 19:37:34.671 INFO  [317257] [reset_logfile@349] Version v2.11.6
2025-08-01 19:37:34.671 INFO  [317257] [reset_logfile@353] Command line: /nix/store/fn93ncy7p9hvx5l4hf9ncr9b3f711yzf-hypseus-singe-2.11.6/bin/hypseus.bin singe vldp -framefile /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.hypseus/singe/johnnyrock/johnnyrock.singe -homedir /home/keenan/.hypseus -datadir /home/keenan/.hypseus -fullscreen -sound_buffer 2048 -volume_nonvldp 5 -volume_vldp 20
2025-08-01 19:37:34.671 INFO  [317257] [reset_logfile@354] CPU : AMD || Mem : 63872 megs
2025-08-01 19:37:34.674 INFO  [317257] [reset_logfile@355] OS : Linux 6.16.0-cachyos || Video : Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/790
2025-08-01 19:37:35.066 INFO  [317257] [reset_logfile@356] RGB2YUV Function: C
2025-08-01 19:37:35.066 INFO  [317257] [reset_logfile@362] Line Blending Function: C
2025-08-01 19:37:35.066 INFO  [317257] [reset_logfile@369] Audio Mixing Function: C
2025-08-01 19:37:35.334 INFO  [317257] [SDL_input_init@619] No joysticks detected
2025-08-01 19:37:38.032 INFO  [317257] [video::notify_stats@2306] Viewport Stats:|w:640x480|v:640x480|o:320x240|l:2560x1440|o
2025-08-01 19:37:39.034 INFO  [317257] [ldp_vldp::read_frame_conversions@1032] Framefile parse succeeded. Video/Audio directory is: /home/keenan/.hypseus/singe/johnnyrock/./
2025-08-01 19:37:39.054 INFO  [317257] [printline@95] Starting Singe version: 1.90.4
2025-08-01 19:37:39.107 INFO  [317257] [printline@95] SINGE: Singe version compatible with ratio adjustment.
2025-08-01 19:37:39.277 INFO  [317257] [video::notify_stats@2306] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:2560x1440|o
2025-08-01 19:37:42.066 INFO  [317257] [printline@95] SINGE: Playing CDROM version 1.0b
2025-08-01 19:37:48.394 INFO  [317257] [video::notify_stats@2306] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:640x480|u
```
## `nixpkgs-review` result for [#430133](https://github.com/NixOS/nixpkgs/pull/430133)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430133`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16678859663

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hypseus-singe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hypseus-singe

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hypseus-singe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hypseus-singe

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
