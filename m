From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa-unwrapped: fix icon association to desktop file
Date: Sat, 19 Sep 2026 03:52:31 +0000
Message-ID: <557153.c5739155504@nixpkgs.nixlore.dev>
In-Reply-To: <557153@nixpkgs.nixlore.dev>
References: <557153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557153#issuecomment-5739155504
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the firefoxpwa desktop item looks like this 
```
[Desktop Entry]
Actions=new-private-window;new-window;profile-manager-window
Categories=Network;WebBrowser
Exec=firefoxpwa --name firefoxpwa %U
GenericName=Web Browser
Icon=firefoxpwa
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;x-scheme-handler/http;x-scheme-handler/https
Name=firefoxpwa
StartupNotify=true
StartupWMClass=firefoxpwa
Terminal=false
Type=Application
Version=1.5

[Desktop Action new-private-window]
Exec=firefoxpwa --private-window %U
Name=New Private Window

[Desktop Action new-window]
Exec=firefoxpwa --new-window %U
Name=New Window
```
and the icon can be found at `/run/current-system/sw/share/icons/hicolor/scalable/apps/si.filips.FirefoxPWA.svg`

and si.filips.FirefoxPWA doesn't match firefoxpwa

not sure what else to say

the concern, I should clarify is not of PWAs created by firefoxpwa but rather it's own icon
