From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkcd-font: use installFonts hook
Date: Wed, 01 Apr 2026 16:14:24 +0000
Message-ID: <505701.c4171208432@nixpkgs.nixlore.dev>
In-Reply-To: <505701@nixpkgs.nixlore.dev>
References: <505701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505701#issuecomment-4171208432
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I can build `webfont` package:

```
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o xkcd-font.webfont -A pkgs.xkcd-font.webfonts && find -L xkcd-font.webfonts
```

```
xkcd-font-webfont
xkcd-font-webfont/share
xkcd-font-webfont/share/fonts
xkcd-font-webfont/share/fonts/woff
xkcd-font-webfont/share/fonts/woff/xkcd-script.woff
```
