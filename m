From: "oscar370" <oscar370@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Protontricks: Returned empty string
Date: Thu, 26 Mar 2026 04:45:18 +0000
Message-ID: <503592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503592
X-GitHub-Login: oscar370
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

 When I open a prefix, the last thing I get is a window that says: “returnend empty string.” And the gui closes.

### Steps to reproduce

Open any prefix.
Continue through the information windows until you reach the error.

### Expected behaviour

 The panel for configuring the prefix should be displayed, for example, the installation of Windows components.

### Screenshots

_No response_

### Relevant log output

```console
protontricks (DEBUG): Stream log handler added
protontricks (INFO): Found Steam directory at /home/oscar/.local/share/Steam
protontricks (INFO): Steam Runtime disabled.
protontricks (INFO): WINETRICKS environment variable is not available. Searching from $PATH.
protontricks (DEBUG): Following candidates found for the Steam library path /home/oscar/.local/share/Steam: [PosixPath('/home/oscar/.local/share/Steam')]
protontricks (DEBUG): Found Steam library folder /home/oscar/.local/share/Steam. Is Flatpak path: False, Is XDG Steam path: True.
protontricks (DEBUG): Following candidates found for the Steam library path /mnt/d/Juegos/Steam: [PosixPath('/mnt/d/Juegos/Steam')]
protontricks (DEBUG): Found Steam library folder /mnt/d/Juegos/Steam. Is Flatpak path: False, Is XDG Steam path: False.
protontricks (INFO): Found 2 Steam library folders
protontricks (DEBUG): Following inaccessible paths were found: set()
protontricks (DEBUG): Following paths have been ignored: set()
protontricks (DEBUG): Creating SteamApp from manifest file in /home/oscar/.local/share/Steam/steamapps/appmanifest_228980.acf
protontricks (DEBUG): Found compatdata directories for app 228980: []
protontricks (DEBUG): Creating SteamApp from manifest file in /home/oscar/.local/share/Steam/steamapps/appmanifest_1493710.acf
protontricks (DEBUG): Found compatdata directories for app 1493710: [PosixPath('/home/oscar/.local/share/Steam/steamapps/compatdata/1493710/pfx')]
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_1903340.acf
protontricks (DEBUG): Found compatdata directories for app 1903340: [PosixPath('/mnt/d/Juegos/Steam/steamapps/compatdata/1903340/pfx')]
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_1070560.acf
protontricks (DEBUG): Found compatdata directories for app 1070560: []
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_108600.acf
protontricks (DEBUG): Found compatdata directories for app 108600: []
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_1628350.acf
protontricks (DEBUG): Found compatdata directories for app 1628350: []
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_1391110.acf
protontricks (DEBUG): Found compatdata directories for app 1391110: []
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_2054970.acf
protontricks (DEBUG): Found compatdata directories for app 2054970: []
protontricks (DEBUG): Creating SteamApp from manifest file in /mnt/d/Juegos/Steam/steamapps/appmanifest_489830.acf
protontricks (DEBUG): Found compatdata directories for app 489830: [PosixPath('/mnt/d/Juegos/Steam/steamapps/compatdata/489830/pfx')]
protontricks (DEBUG): Parsing custom compatibility tool manifest at /home/oscar/.local/share/Steam/compatibilitytools.d/Proton-GE Latest/compatibilitytool.vdf
protontricks (DEBUG): Found custom compatibility tool Proton-GE Latest at /home/oscar/.local/share/Steam/compatibilitytools.d/Proton-GE Latest
protontricks (DEBUG): Parsing custom compatibility tool manifest at /home/oscar/.local/share/Steam/compatibilitytools.d/LegacyRuntime/compatibilitytool.vdf
protontricks (DEBUG): Found Steam user entries: [{'steamid3': 391609108, 'account_name': 'oscar3703', 'timestamp': '1772750245'}]
protontricks (INFO): Currently logged-in Steam user: oscar3703
protontricks (DEBUG): Found compatdata directories for app 3805640617: [PosixPath('/home/oscar/.local/share/Steam/steamapps/compatdata/3805640617/pfx')]
protontricks (DEBUG): Creating SteamApp from non-Steam shortcut in /mnt/d/Juegos/Modding/ADF
protontricks (DEBUG): Found compatdata directories for app 2543477116: [PosixPath('/home/oscar/.local/share/Steam/steamapps/compatdata/2543477116/pfx')]
protontricks (DEBUG): Creating SteamApp from non-Steam shortcut in /mnt/d/Juegos/Modding/ADF
protontricks (INFO): Found 2 Steam shortcuts running using Steam compatibility tools
protontricks (INFO): Using 'yad' as GUI provider
protontricks (DEBUG): Finding Steam compat tool name for appid 489830
protontricks (DEBUG): Loading appinfo.vdf in /home/oscar/.local/share/Steam/appcache/appinfo.vdf
protontricks (DEBUG): appinfo.vdf has magic number b')DV\x07'
protontricks (DEBUG): Found CompatToolMapping entry
protontricks (INFO): User has configured app Proton version (CompatToolMapping): Proton-GE Latest
protontricks (INFO): User has configured default Proton version (CompatToolMapping): Proton-GE Latest
protontricks (INFO): Found active custom compatibility tool: Proton-GE Latest
protontricks (INFO): Active compatibility tool is a Proton installation
protontricks (DEBUG): Following Wine DLL overrides already set: {}
protontricks (DEBUG): Setting Wine DLL override: dxgi=n
protontricks (DEBUG): Setting Wine DLL override: d3d9=n
protontricks (DEBUG): Setting Wine DLL override: d3d10core=n
protontricks (DEBUG): Setting Wine DLL override: d3d11=n
protontricks (DEBUG): Setting Wine DLL override: d3d12=n
protontricks (DEBUG): Setting Wine DLL override: d3d12core=n
protontricks (DEBUG): Setting Wine DLL override: nvapi=n
protontricks (DEBUG): Setting Wine DLL override: nvapi64=n
protontricks (DEBUG): Setting Wine DLL override: nvofapi64=n
protontricks (DEBUG): Setting Wine DLL override: nvcuda=b
protontricks (DEBUG): Setting default env var: WINE_LARGE_ADDRESS_AWARE=1
protontricks (DEBUG): Setting default env var: DXVK_ENABLE_NVAPI=1
protontricks (INFO): Created Steam Runtime Wine binary directory at /home/oscar/.cache/protontricks/proton/Proton-GE Latest/bin
protontricks (INFO): WINE environment variable is not available. Setting WINE environment variable to Proton bundled version.
protontricks (INFO): WINESERVER environment variable is not available. Setting WINESERVER environment variable to Proton bundled version
protontricks (INFO): Attempting to run command ['/nix/store/3c3pgkk0i2gybbpmg5f7z5j304jn7hmd-winetricks-20260125/bin/winetricks', '--gui']
Executing cd /nix/store/3c3pgkk0i2gybbpmg5f7z5j304jn7hmd-winetricks-20260125/bin
winetricks GUI enabled, using zenity 4.2.1
------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
------------------------------------------------------
WINEPREFIX INFO:
Drive C: total 36
drwxr-xr-x  9 oscar users 4096 mar  5 11:39 .
drwxr-xr-x  4 oscar users 4096 mar  5 16:59 ..
drwxr-xr-x  2 oscar users 4096 mar  5 12:58 openxr
drwxr-xr-x  6 oscar users 4096 mar  5 11:39 Program Files
drwxr-xr-x  7 oscar users 4096 mar  5 11:39 Program Files (x86)
drwxr-xr-x  4 oscar users 4096 mar  5 11:39 ProgramData
drwxr-xr-x  4 oscar users 4096 mar  5 11:39 users
drwxr-xr-x  3 oscar users 4096 mar  5 11:39 vrclient
drwxr-xr-x 22 oscar users 4096 mar  5 11:40 windows

Registry info:
/mnt/d/Juegos/Steam/steamapps/compatdata/489830/pfx/system.reg:#arch=win64
/mnt/d/Juegos/Steam/steamapps/compatdata/489830/pfx/userdef.reg:#arch=win64
/mnt/d/Juegos/Steam/steamapps/compatdata/489830/pfx/user.reg:#arch=win64
------------------------------------------------------
------------------------------------------------------
warning: /home/oscar/.cache/protontricks/proton/Proton-GE Latest/bin/wine cmd.exe /c echo '%AppData%' returned empty string, error message "protontricks - wine 79904: Checking for running wineserver instance
protontricks - wine 79904: Setting default env: WINEFSYNC=1
protontricks - wine 79904: Setting default env: WINEESYNC=1
protontricks - wine 79904: Starting Wine process directly, Steam runtime: off
fsync: up and running."
```

### Additional context

I've already reported this issue in the Protontricks repository; the maintainer mentioned that it's a bug in the NixOS package: https://github.com/Matoking/protontricks/issues/469

There's also another issue in that same repository where the maintainer explains the problem in more detail: https://github.com/Matoking/protontricks/issues/461#issuecomment-4026163616

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260303.8c809a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/affmc6lhad8f6q3iaa3iydcdjwr8lwgp-source`

### Notify maintainers


@kira-bruneau
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503592
