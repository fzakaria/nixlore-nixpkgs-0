From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Sun, 01 Feb 2026 07:23:27 +0000
Message-ID: <484191.c3830523498@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3830523498
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but the problem with the options naming issue I tried to explain earlier, is that setting services.xserver.xkb.layout doesn't mean you are pulling the xkb package :)

Of course you're pulling the xkb package (`xkeyboard_config`), you're not depending on the entirety of X.org, but how would you be able to parse and use XKB layouts otherwise?

> I think I'm fine with xkb as it seems to be the de-facto standard even for Wayland.

Yeah, Wayland decided to reuse the entire XKB specification. I say sadly, because It's one of the massively overcomplicated parts of X.org.
