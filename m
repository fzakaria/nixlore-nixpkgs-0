From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenBoard : QT bug
Date: Mon, 04 May 2026 12:49:13 +0000
Message-ID: <516071.c4371171142@nixpkgs.nixlore.dev>
In-Reply-To: <516071@nixpkgs.nixlore.dev>
References: <516071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516071#issuecomment-4371171142
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's your desktop environment/compositor?

In my case it shows these logs but Openboard (both the old version from `nixos-25.11` and 1.7.7 from `nixos-unstable`) still launches (Hyprland 0.53.4)
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
```
