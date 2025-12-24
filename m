From: "coglinks" <coglinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: steam fails to launch x86_64-linux
Date: Wed, 24 Dec 2025 04:30:23 +0000
Message-ID: <473691.c3688642196@nixpkgs.nixlore.dev>
In-Reply-To: <473691@nixpkgs.nixlore.dev>
References: <473691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473691#issuecomment-3688642196
X-GitHub-Login: coglinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ steam --reset
steam.sh[196804]: Running Steam on nixos 25.11 64-bit
steam.sh[196804]: STEAM_RUNTIME is enabled automatically
setup.sh[196861]: Steam runtime environment up-to-date!
steam.sh[196804]: warning: SDL_VIDEODRIVER='wayland' does not allow fallback, use 'wayland,x11' instead
steam.sh[196804]: Log already open
steam.sh[196804]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6
steam.sh[196804]: Steam client's requirements are satisfied
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
SaveRegistryVDF
SaveRegistryVDF completed successfully
SaveRegistryVDF
SaveRegistryVDF completed successfully
[2025-12-24 07:27:56] Startup - updater built Dec 23 2025 00:47:59
[2025-12-24 07:27:56] Startup - Steam Client launched with: '/home/incogshift/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened' '--reset'
12/24 07:27:56 minidumps folder is set to /tmp/dumps
12/24 07:27:56 Init: Installing breakpad exception handler for appid(steam)/version(1766451605)/tid(197150)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
CProcessEnvironmentManager is ready, 6 preallocated environment variables.
SaveRegistryVDF
SaveRegistryVDF completed successfully
SaveRegistryVDF
SaveRegistryVDF completed successfully
[2025-12-24 07:27:56] Process started with command-line: '/home/incogshift/.local/share/Steam/ubuntu12_32/steam' '-child-update-ui' '-child-update-ui-socket' '8' '-srt-logger-opened' '--reset'
12/24 07:27:56 minidumps folder is set to /tmp/dumps
[2025-12-24 07:27:56] Using update UI: xwin
12/24 07:27:56 Init: Installing breakpad exception handler for appid(steam)/version(0)/tid(197151)
[2025-12-24 07:27:56] Create window
[2025-12-24 07:27:56] Loading cached metrics from disk (/home/incogshift/.local/share/Steam/package/steam_client_metrics.bin)
[2025-12-24 07:27:56] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2025-12-24 07:27:56] Using the following download hosts for Public, Realm steamglobal
[2025-12-24 07:27:56] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-12-24 07:27:56] Checking for update on startup
[2025-12-24 07:27:56] Checking for available updates...
[2025-12-24 07:27:56] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2025-12-24 07:27:56] Manifest download: send request
[2025-12-24 07:27:56] Set percent complete: 0
[2025-12-24 07:27:56] Set status message: Checking for available updates...
[2025-12-24 07:27:56] Set percent complete: -1
[2025-12-24 07:27:56] Manifest download: waiting for download to finish
[2025-12-24 07:27:57] Manifest download: finished
[2025-12-24 07:27:57] Download skipped: /steam_client_ubuntu12 version 1766451605, installed version 1766451605, existing pending version 0
[2025-12-24 07:27:57] Nothing to do
[2025-12-24 07:27:57] Verifying installation...
[2025-12-24 07:27:57] Verifying all executable checksums
[2025-12-24 07:27:57] Set percent complete: -1
[2025-12-24 07:27:57] Set status message: Verifying installation...
[2025-12-24 07:27:58] Show window
[2025-12-24 07:27:59] Verification complete
UpdateUI: skip show logo
[2025-12-24 07:27:59] Destroy window
dlmopen /home/incogshift/.local/share/Steam/ubuntu12_32/steamui.so failed: /nix/store/59hmshs5ln1c3d4m20srdvq6d020pmsb-util-linux-minimal-2.41.2-lib/lib/libmount.so.1: file too short
dlmopen steamui.so failed: /nix/store/59hmshs5ln1c3d4m20srdvq6d020pmsb-util-linux-minimal-2.41.2-lib/lib/libmount.so.1: file too short
Failed to load steamui.so - dlerror(): (null)
[2025-12-24 07:27:59] Shutdown
[2025-12-24 07:27:59] Fatal error: Failed to load steamui.so
SaveRegistryVDF
SaveRegistryVDF completed successfully

$ [2025-12-24 07:28:58] ProcessNextMessage: socket disconnected
[2025-12-24 07:28:58] No more messages are expected - exiting
```
