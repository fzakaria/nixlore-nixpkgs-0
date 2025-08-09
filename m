From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesen: .desktop tries to launch /lib/mesen/Mesen instead of /bin/Mesen
Date: Sat, 09 Aug 2025 09:19:34 +0000
Message-ID: <431957.c3170528509@nixpkgs.nixlore.dev>
In-Reply-To: <431957@nixpkgs.nixlore.dev>
References: <431957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431957#issuecomment-3170528509
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it with

```console
$ find / | grep esen.desktop
/home/USER/.local/share/applications/mesen.desktop
$ cat ~/.local/share/applications/mesen.desktop
[Desktop Entry]
Type=Application
Name=Mesen
Comment=Emulator
Keywords=game;emulator;emu
Categories=GNOME;GTK;Game;Emulator;
Exec=/nix/store/16hmbk517lh69fziw66vgw9z8vvpd3bc-mesen-2.0.0-unstable-2025-04-01/lib/mesen/Mesen %f
NoDisplay=false
StartupNotify=true
Icon=MesenIcon
MimeType=
```
