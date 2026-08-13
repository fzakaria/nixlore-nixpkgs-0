From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Thu, 13 Aug 2026 16:41:45 +0000
Message-ID: <552327.c5283644310@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5283644310
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it with other Qt apps such as `vlc`. Here are the logs:
```
$ QT_STYLE_OVERRIDE=Oxygen nix shell nixpkgs#vlc -c vlc
VLC media player 3.0.23 Vetinari (revision 3.0.23-2)
[00005e4a7f69b5a0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
QApplication: invalid style override 'Oxygen' passed, ignoring it.
	Available styles: Breeze, qt5ct-style, Oxygen, Windows, Fusion
kf.windowsystem: Could not find any platform plugin
[00005e4a7f72bee0] main playlist: playlist is empty
```
And then `vlc` starts up normally.

Oxygen being simultaneously available and invalid suggests that there is at least something wrong with the style.
