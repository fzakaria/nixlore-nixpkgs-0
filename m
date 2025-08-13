From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mindustry or mindustry-wayland: no sound
Date: Wed, 13 Aug 2025 05:48:01 +0000
Message-ID: <431572.c3182274917@nixpkgs.nixlore.dev>
In-Reply-To: <431572@nixpkgs.nixlore.dev>
References: <431572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431572#issuecomment-3182274917
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get when I run `mindustry` from the terminal:
```
$ mindustry
[I] Initialized Discord rich presence.
[I] [Core] Initialized SDL v2.32.56
[I] [Audio] Initialized SoLoud 202111 using MiniAudio at 44100hz / 900 samples / 2 channels
[I] [GL] Version: OpenGL 4.6.0 / AMD / AMD Radeon RX 6800 XT (radeonsi, navi21, LLVM 19.1.7, DRM 3.61, 6.12.41)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 17.0.15
[I] [RAM] Available: 7.8 GB
[I] [Mindustry] Version: 146
[I] Total time to load: 2676ms
[I] Fetching community servers at https://raw.githubusercontent.com/Anuken/Mindustry/master/servers_v7.json
[I] Fetched 34 community servers.
```
I also tried moving the `~/.local/share/Mindustry` folder and running the `mindustry` command, but I still get the same terminal output above and no sound; also a clean save file.

I noticed that there was some interaction with Dissord, so I close the Discord from the system tray but still get no sound from the game:
```
$ mindustry
[I] [Core] Initialized SDL v2.32.56
[I] [Audio] Initialized SoLoud 202111 using MiniAudio at 44100hz / 900 samples / 2 channels
[I] [GL] Version: OpenGL 4.6.0 / AMD / AMD Radeon RX 6800 XT (radeonsi, navi21, LLVM 19.1.7, DRM 3.61, 6.12.41)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 17.0.15
[I] [RAM] Available: 7.8 GB
[I] [Mindustry] Version: 146
[I] Total time to load: 2617ms
[I] Fetching community servers at https://raw.githubusercontent.com/Anuken/Mindustry/master/servers_v7.json
[I] Fetched 34 community servers.

```
The other thing I tired to do is install Mindustry through a Flakpak, but also no sound there either:
```
 flatpak run com.github.Anuken.Mindustry
[I] [Core] Initialized SDL v2.0.10
[I] [Audio] Initialized SoLoud 202111 using MiniAudio at 44100hz / 900 samples / 2 channels
[I] [GL] Version: OpenGL 4.6.0 / AMD / AMD Radeon RX 6800 XT (radeonsi, navi21, LLVM 17.0.6, DRM 3.61, 6.12.41)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 17.0.13
[I] [RAM] Available: 7.8 GB
[I] [Mindustry] Version: 146
[I] Total time to load: 2542ms
[I] Fetching community servers at https://raw.githubusercontent.com/Anuken/Mindustry/master/servers_v7.json
[I] Fetched 34 community servers.

```
--Edit--
https://github.com/user-attachments/assets/ec87133e-683f-467f-b7b5-93db4561feff
Flatpak version shows an icon for the `java-miniaudi0`.

https://github.com/user-attachments/assets/0cfe13c4-791a-4389-ba0c-ed6a5e079d3d

Another thing I noticed is the that the sound icon on the taskbar doesn't show the Flatpak version but does for the nixpkgs version. Still no sound coming from either application.

I am getting sound from FreeTube which is marked as Chromium in the Audio Volume panel.
