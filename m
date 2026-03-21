From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.2 -> 1.16.6
Date: Sat, 21 Mar 2026 15:53:14 +0000
Message-ID: <501975.r3986174276@nixpkgs.nixlore.dev>
In-Reply-To: <501975@nixpkgs.nixlore.dev>
References: <501975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501975#pullrequestreview-3986174276
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Lossless Scaling working as well.
```
Faugus Launcher 1.16.5

=== GLOBAL ENVIRONMENT VARIABLES ===
PROTON_FSR4_RDNA3_UPGRADE=1
PROTON_USE_NTSYNC=1

=== ENVIRONMENT VARIABLES ===
DRI_PRIME=1
GAMEID=battlenet
LOG_DIR=battlenet
LSFGVK_DLL_PATH=/home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
LSFGVK_ENV=1
LSFGVK_FLOW_SCALE=1.0
LSFGVK_MULTIPLIER=1
LSFGVK_PERFORMANCE_MODE=0
LSFG_DLL_PATH=/home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
LSFG_EXPERIMENTAL_PRESENT_MODE=fifo
LSFG_FLOW_SCALE=1.0
LSFG_HDR_MODE=0
LSFG_LEGACY=1
LSFG_MULTIPLIER=1
LSFG_PERFORMANCE_MODE=0
PROTONFIXES_DISABLE=1
PROTONPATH=GE-Proton10-proton-cachyos-nero-nix
PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/faugus-launcher/components/be
PROTON_EAC_RUNTIME=/home/keenan/.config/faugus-launcher/components/eac
PROTON_ENABLE_HDR=1
PROTON_ENABLE_WAYLAND=1
PROTON_USE_WOW64=1
WINEPREFIX=/home/keenan/Games/faugus/battlenet
WINE_SIMULATE_WRITECOPY=1

=== UMU-LAUNCHER COMMAND ===
/nix/store/0gc3yamz4v1zshzg9iqwrmr6zh81p4fn-umu-launcher-1.3.0/bin/umu-run '/home/keenan/Games/faugus/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net.exe'

Updating UMU-Launcher... 1.4.0-rc3-patch2
Components are up to date.
INFO: umu-launcher version 1.3.0 (3.13.12 (main, Feb  3 2026, 17:53:27) [GCC 15.2.0])
INFO: steamrt3 is up to date
pressure-vessel-wrap[1102098]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[1102098]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[1102098]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[1102098]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[1102236]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[1102236]: W: Recovering by keeping our previous LD_LIBRARY_PATH
pv-adverb[1102236]: W: Cannot create temporary directory for platform specific libraries: mkdirat: No such file or directory
pv-adverb[1102236]: W: Cannot create temporary directory for locales: mkdirat: No such file or directory
ProtonFixes[1102247] WARN: Skipping fix execution. We are probably running a unit test.
ProtonFixes[1102247] INFO: Found reachable URL https://download.amd.com/dir/bin/amdxcffx64.dll/67A4D2BC10ad000/amdxcffx64.dll
ProtonFixes[1102247] INFO: Using version 4.0.0 of amdxcffx64.dll
ProtonFixes[1102247] INFO: Using version 4.0.0 of amdxcffx64.dll
ProtonFixes[1102247] INFO: Automatic FSR4 upgrade enabled.
ProtonFixes[1102247] WARN: Skipping fix execution. We are probably running a unit test.
Proton: /home/keenan/Games/faugus/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net.exe
lsfg-vk: Loaded configuration for explorer.exe:
  Using DLL from: /home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
  Multiplier: 1
  Flow Scale: 1
  Performance Mode: Disabled
  HDR Mode: Disabled
lsfg-vk: Shaders extracted successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Loaded configuration for Agent.exe:
  Using DLL from: /home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
  Multiplier: 1
  Flow Scale: 1
  Performance Mode: Disabled
  HDR Mode: Disabled
lsfg-vk: Shaders extracted successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Loaded configuration for CrBrowserMain:
  Using DLL from: /home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
  Multiplier: 1
  Flow Scale: 1
  Performance Mode: Disabled
  HDR Mode: Disabled
lsfg-vk: Shaders extracted successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Vulkan device layer initialized successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Swapchain context created (using 5 images).
lsfg-vk: Swapchain context created (using 5 images).
lsfg-vk: Swapchain context created (using 5 images).
lsfg-vk: Loaded configuration for Agent.exe:
  Using DLL from: /home/keenan/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll
  Multiplier: 1
  Flow Scale: 1
  Performance Mode: Disabled
  HDR Mode: Disabled
lsfg-vk: Shaders extracted successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Vulkan instance layer initialized successfully.
lsfg-vk: Swapchain context created (using 5 images).
lsfg-vk: Swapchain context created (using 5 images).
```
## `nixpkgs-review` result for [#501975](https://github.com/NixOS/nixpkgs/pull/501975)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501975`
Commit: [`8630c7cf5bda355489e6b4d2b9a4259ae0bb4d18`](https://github.com/NixOS/nixpkgs/commit/8630c7cf5bda355489e6b4d2b9a4259ae0bb4d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8630c7cf5bda355489e6b4d2b9a4259ae0bb4d18..pull/501975/head))
Merge: [`99db4463b756094d6bac92eb94811e34d58244a3`](https://github.com/NixOS/nixpkgs/commit/99db4463b756094d6bac92eb94811e34d58244a3)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/23383114782

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- faugus-launcher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
