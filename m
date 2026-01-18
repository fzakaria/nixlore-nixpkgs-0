From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sun, 18 Jan 2026 02:41:01 +0000
Message-ID: <478650.c3764771329@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3764771329
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove   "-DCMAKE_DISABLE_PRECOMPILE_HEADERS=ON"

add this patch https://github.com/mio-19/nurpkgs/blob/main/pkgs/musescore-evolution/musescore-evolution-pch-fix.patch

now error is on install stage

```
gcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/FreeSans.ttf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/mscoreTab.ttf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/mscore-BC.ttf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/BravuraText.otf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/LelandText.otf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/PetalumaText.otf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/PetalumaScript.otf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/FinaleMaestroText-Regular.otf
       > -- Installing: /nix/store/f309vga351zn0jzbi1lmvqvwgcwnqipp-musescore-evolution-3.7.0-unstable-20260112/mscore.app/Contents/Resources/fonts/FinaleBroadwayText.otf
       > CMake Error at main/cmake_install.cmake:87 (file):
       >   file INSTALL cannot find
       >   "/nix/var/nix/builds/nix-23674-3256290402/qtbase-bebdfd5/$(out)/$(qtQmlPrefix)":
       >   No such file or directory.
       > Call Stack (most recent call first):
       >   cmake_install.cmake:77 (include)
       >
       >
       > FAILED: [code=1] CMakeFiles/install.util
       > cd /nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build && /nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/bin/cmake -P cmake_install.cmake
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/6kx2bfmvyzvqaqd4zw7n2jm968f86mnh-musescore-evolution-3.7.0-unstable-20260112.drv'.
```
