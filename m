From: "BackflipPenguin" <BackflipPenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: proton fails to start
Date: Tue, 09 Dec 2025 02:58:43 +0000
Message-ID: <468504.c3629995711@nixpkgs.nixlore.dev>
In-Reply-To: <468504@nixpkgs.nixlore.dev>
References: <468504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468504#issuecomment-3629995711
X-GitHub-Login: BackflipPenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try the standard nvidia driver (also with closed module perhaps) and regular proton rather than cachyos custom foo?

Same error, however, I found a way to launch games using steam-run:
```
export STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/user/.steam/steam 
export STEAM_COMPAT_DATA_PATH=/home/user/.steam/steam/steamapps/compatdata/632360/
steam-run /nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool/proton run /home/user/.local/share/Steam/steamapps/common/Risk\ of\ Rain\ 2/Risk\ of\ Rain\ 2.exe 
```
The game runs without any issues so I don't think there's a problem with the graphics driver.
