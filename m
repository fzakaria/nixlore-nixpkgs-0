From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Sun, 03 Aug 2025 09:41:22 +0000
Message-ID: <428005.c3148301718@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3148301718
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:
```
[simon@nixos:~]$ cat /run/current-system/sw/share/applications/com.system76.CosmicFiles.desktop
#TODO: more build-out, desktop actions, translations?
[Desktop Entry]
Name=COSMIC Files
Name[pl]=Pliki COSMIC
Name[pt_BR]=Arquivos
Name[hu]=COSMIC Fájlok
Name[pt]=Arquivos
Exec=cosmic-files %U
Terminal=false
Type=Application
StartupNotify=true
Icon=com.system76.CosmicFiles
Categories=COSMIC;Utility;FileManager;
Keywords=Folder;Manager;
Keywords[pl]=Katalogi;Pliki;Menedżer;
Keywords[pt]=Pastas;Gerenciador;Arquivos;Gestor;Explorer;
Keywords[hu]=mappa;fájl;kezelő
MimeType=inode/directory;
```
