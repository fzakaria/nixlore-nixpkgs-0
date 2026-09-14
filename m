From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: nixpkgs ships unstable version
Date: Mon, 14 Sep 2026 08:10:38 +0000
Message-ID: <563105.c5660967665@nixpkgs.nixlore.dev>
In-Reply-To: <563105@nixpkgs.nixlore.dev>
References: <563105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563105#issuecomment-5660967665
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-3858164896 and https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-4118031842

It's unfortunate that Krita 6 is currently lagging behind, but I'd recommend opening bug reports directly upstream and contributing if possible. Krita 6 is the path forward: Qt 5 was released way back in 2012, so the migration is unavoidable. I know dealing with buggy software is frustrating, but upstream clearly needs a hand right now, so contributing in whatever way you can is the best way to support a project you love.

From the developers website:

> Krita 6 is our Qt6 port of Krita, that is, when you build Krita 5.3 with Qt5, you get Krita 5.3, but when it is build with Qt6, you get Krita 6.
There are also so many changes between Qt5 to Qt6 that it is inevitable that there will be bugs in Krita 6 that are not present in Krita 5. Our focus will from now on be on making Krita 6 as stable as possible.
https://krita.org/en/release-notes/krita-5-3-release-notes/

It's also worth noting that almost all other major Linux distros have already made the switch to Krita 6.
