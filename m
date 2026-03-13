From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protontricks: can't install visual C++ runtime libraries
Date: Fri, 13 Mar 2026 21:48:32 +0000
Message-ID: <479497.c4058175822@nixpkgs.nixlore.dev>
In-Reply-To: <479497@nixpkgs.nixlore.dev>
References: <479497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479497#issuecomment-4058175822
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the system wine as mentioned above, but I just get this:
```
WINE=/nix/store/ykgpxgiry86jbn7rbycd54rs4d3955z8-wine-wow64-11.0/bin/wine GSK_RENDERER=gl protontricks --gui
Executing cd /nix/store/3c3pgkk0i2gybbpmg5f7z5j304jn7hmd-winetricks-20260125/bin
winetricks GUI enabled, using zenity 4.2.1
------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------
------------------------------------------------------
warning: Unknown file arch of /nix/store/ykgpxgiry86jbn7rbycd54rs4d3955z8-wine-wow64-11.0/bin/wine.
------------------------------------------------------
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
------------------------------------------------------
warning: WoW64 type could not be detected.
------------------------------------------------------
------------------------------------------------------
WINEPREFIX INFO:
Drive C: total 36
drwxr-xr-x  9 krutonium users 4096 Feb 12 00:04 .
drwxr-xr-x  4 krutonium users 4096 Mar 13 17:45 ..
drwxr-xr-x  2 krutonium users 4096 Mar 13 17:41 openxr
drwxr-xr-x  6 krutonium users 4096 Feb 12 00:16 ProgramData
drwxr-xr-x  6 krutonium users 4096 Feb 12 00:04 Program Files
drwxr-xr-x  7 krutonium users 4096 Feb 12 00:04 Program Files (x86)
drwxr-xr-x  5 krutonium users 4096 Mar 13 17:29 users
drwxr-xr-x  3 krutonium users 4096 Feb 12 00:04 vrclient
drwxr-xr-x 22 krutonium users 4096 Mar 13 17:41 windows

Registry info:
/drives/500GSSD/SteamLibrary/steamapps/compatdata/1091500/pfx/system.reg:#arch=win64
/drives/500GSSD/SteamLibrary/steamapps/compatdata/1091500/pfx/userdef.reg:#arch=win64
/drives/500GSSD/SteamLibrary/steamapps/compatdata/1091500/pfx/user.reg:#arch=win64
------------------------------------------------------
------------------------------------------------------
warning: /nix/store/ykgpxgiry86jbn7rbycd54rs4d3955z8-wine-wow64-11.0/bin/wine cmd.exe /c echo '%AppData%' returned empty string, error message "" 
------------------------------------------------------
```
It asks me for the game, goes through some dialogs, then prints that info and exits.

(`GSK_RENDERER=gl` present to silence a message about using the wrong name and should rename to gl - Will fix that later, but it's unrelated to the issue.)
