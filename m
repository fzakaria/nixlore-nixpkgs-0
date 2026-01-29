From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Thu, 29 Jan 2026 11:35:43 +0000
Message-ID: <484191.c3817102285@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3817102285
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It doesn't really make your system depend on any xorg library.
> > 
> > 
> > Isn't xkb itself an X.Org library?
> 
> Yes, but the problem with the options naming issue I tried to explain earlier, is that setting `services.xserver.xkb.layout` doesn't mean you are pulling the `xkb` package :). I know it is confusing, and that's what [#308475](https://github.com/NixOS/nixpkgs/pull/308475) promises to help with.

Sorry, I misunderstood you then. Just for my own curiosity, can you quickly summarize how the `.xkb.layout` option works without xkb? It was not immediately obvious to me by reading [xserver.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/xserver.nix) and [kmscon.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/ttys/kmscon.nix).

> Do you know if it is still maintained? And if so by who?

To answer my own question: See https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config and https://github.com/xkbcommon/libxkbcommon
