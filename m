From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Thu, 29 Jan 2026 10:55:22 +0000
Message-ID: <484191.c3816917885@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3816917885
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It doesn't really make your system depend on any xorg library.
> 
> Isn't xkb itself an X.Org library?

Yes, but the problem with the options naming issue I tried to explain earlier, is that setting `services.xserver.xkb.layout` doesn't mean you are pulling the `xkb` package :). I know it is confusing, and that's what https://github.com/NixOS/nixpkgs/pull/308475 promises to help with.
