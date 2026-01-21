From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak: segmentation fault
Date: Wed, 21 Jan 2026 11:58:58 +0000
Message-ID: <481860.c3777710050@nixpkgs.nixlore.dev>
In-Reply-To: <481860@nixpkgs.nixlore.dev>
References: <481860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481860#issuecomment-3777710050
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe not an upstream bug. tested in a fedora vm. cannot reproduce the problem with following setup:
```zsh
sudo wget https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-icon-theme/master/Papirus/64x64/apps/celeste.svg -O /usr/share/icons/hicolor/scalable/apps/celeste.svg
sudo nano /usr/share/applications/ccleste.desktop
[Desktop Entry]
Categories=Game;ActionGame
Comment=Celeste Classic C source port
Exec=ccleste
Icon=ccleste
Name=Ccleste
Type=Application
Version=1.5
```
