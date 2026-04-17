From: "skultix" <skultix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caido: Desktop entry uses AppRun
Date: Fri, 17 Apr 2026 00:35:32 +0000
Message-ID: <479482.c4264392310@nixpkgs.nixlore.dev>
In-Reply-To: <479482@nixpkgs.nixlore.dev>
References: <479482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479482#issuecomment-4264392310
X-GitHub-Login: skultix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump.
Issue persists with the new structure of `caido` => `caido-desktop`. Installing `caido-desktop` gives the following `caido.desktop` file (as of the time of writing):
```desktop
[Desktop Entry]
Name=Caido
Exec=AppRun --no-sandbox %U
Terminal=false
Type=Application
Icon=caido
StartupWMClass=Caido
X-AppImage-Version=0.55.3
Comment=Official desktop application for Caido
Categories=Network;
```
