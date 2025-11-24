From: "piimah" <piimah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: creates multiple `.desktop` units
Date: Mon, 24 Nov 2025 14:34:16 +0000
Message-ID: <461381.c3571099128@nixpkgs.nixlore.dev>
In-Reply-To: <461381@nixpkgs.nixlore.dev>
References: <461381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461381#issuecomment-3571099128
X-GitHub-Login: piimah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same in debian 13 with apt! creates desktop files for every file suffix.

easy fix:
just delete em all and create only one single desktop file for krita.

here the commands:

1. sudo nano /usr/share/applications/krita.desktop

[Desktop Entry]
Version=1.0
Type=Application
Name=Krita
GenericName=Digital Painting
Comment=Open Source Digital Painting Software
Exec=krita
Icon=krita
Terminal=false
Categories=Graphics;Painting;2DGraphics;
StartupNotify=true

ctrl + x    -->    j    --> enter

sudo chmod +x /usr/share/applications/krita.desktop

https://github.com/user-attachments/assets/89bb8752-9f2a-40ce-9032-d8291768a3da
