From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: pnpm_10_29_2 -> pnpm_10
Date: Sun, 28 Jun 2026 13:18:26 +0000
Message-ID: <536279.r4587581430@nixpkgs.nixlore.dev>
In-Reply-To: <536279@nixpkgs.nixlore.dev>
References: <536279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536279#pullrequestreview-4587581430
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Functionality working as expected.
```
08:10:21) [DEBUG]:   [Backend]:         Running Wine command: createprefix
(08:10:21) [INFO]:    [Backend]:         Preventing machine to sleep
(08:10:25) [DEBUG]:   [Backend]:         Getting wine path for C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe.
(08:10:25) [INFO]:    [Backend]:         Checking if wine version exists: Proton-CachyOS Latest
(08:10:25) [DEBUG]:   [Backend]:         Running Wine command: cmd /c winepath -u C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe
(08:10:29) [INFO]:    [Gog]:             Launching Comet!
(08:10:29) [INFO]:    [Gog]:             Launching RoboCop: Rogue City - Unfinished Business: HEROIC_APP_NAME=1318449508 HEROIC_APP_RUNNER=gog GAMEID=umu-0 HEROIC_APP_SOURCE=gog STORE=gog STEAM_COMPAT_INSTALL_PATH="/home/keenan/Games/GOG/RoboCop Rogue City - Unfinished Business" PULSE_SINK=Game PROTON_FSR4_RDNA3_UPGRADE=1 PIPEWIRE_NODE=Game LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/keenan/.local/share/.steam/steam WINEPREFIX="/home/keenan/Games/Heroic/Prefixes/default/RoboCop Rogue City - Unfinished Business" STEAM_COMPAT_DATA_PATH="/home/keenan/Games/Heroic/Prefixes/default/RoboCop Rogue City - Unfinished Business" PROTONPATH="/home/keenan/.local/share/Steam/compatibilitytools.d/Proton-CachyOS Latest" WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_WAYLAND=1 PROTON_ENABLE_HDR=1 PROTON_USE_WOW64=1 PROTON_ENABLE_NVAPI=1 DXVK_NVAPI_ALLOW_OTHER_DRIVERS=1 PROTON_EAC_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId="heroic-RoboCop Rogue City - Unfinished Business" PROTON_LOG_DIR=/home/keenan/.local/share GOGDL_CONFIG_PATH=/home/keenan/.config/heroic/gogdlConfig /nix/store/1w8lrybqa286k26csk659arl1x6z4n3b-heroic-unwrapped-2.22.0/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/gogdl --auth-config-path /home/keenan/.config/heroic/gog_store/auth.json launch "/home/keenan/Games/GOG/RoboCop Rogue City - Unfinished Business" 1318449508 --no-wine --wrapper "game-wrapper "/usr/bin/umu-run"" --platform windows
```
I am seeing an error when attempting to re-auth to Amazon, but probably an upstream issue, as this happens on this change and what's in unstable.
```
(08:15:41) [DEBUG]:   [Nile]:            Getting login data from Nile
(08:15:41) [INFO]:    [Nile]:            Running command: NILE_CONFIG_PATH=/home/keenan/.config/heroic/nile_config /nix/store/1w8lrybqa286k26csk659arl1x6z4n3b-heroic-unwrapped-2.22.0/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/nile auth --login --non-interactive
Error occurred in handler for 'getAmazonLoginData': SyntaxError: Unexpected end of JSON input
    at JSON.parse (<anonymous>)
    at getLoginData (/nix/store/1w8lrybqa286k26csk659arl1x6z4n3b-heroic-unwrapped-2.22.0/opt/heroic/resources/app.asar/build/main/main.js:101:208)
    at processTicksAndRejections (node:internal/process/task_queues:104:5)
    at Session.<anonymous> (node:electron/js2c/browser_init:2:116385)
```
## :white_check_mark: `nixpkgs-review` result for [#536279](https://github.com/NixOS/nixpkgs/pull/536279)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536279`
Commit: [`613e641c95d138ab190bbb24efe65868ecd30f46`](https://github.com/NixOS/nixpkgs/commit/613e641c95d138ab190bbb24efe65868ecd30f46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/613e641c95d138ab190bbb24efe65868ecd30f46..pull/536279/head))
Merge: [`482907eff2bf318fa9d7278610f1bfe8436ebd4a`](https://github.com/NixOS/nixpkgs/commit/482907eff2bf318fa9d7278610f1bfe8436ebd4a)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/28322875487/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- heroic
- heroic-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- heroic-unwrapped

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
