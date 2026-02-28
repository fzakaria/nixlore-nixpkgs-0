From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sat, 28 Feb 2026 08:08:51 +0000
Message-ID: <478074.c3976639160@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3976639160
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pkgs/servers/home-assistant/` has a "component" that depends on `fints`
>
> Why do you want to pin that if it builds fine with version 5?

I thought the same that applies to `pretix-banktool` also applies here: Just knowing that it builds does not mean it'll actually work, and since I don't have a setup to actually confirm that it works, I'll pin it.  (Which is also why I thought I'd have to pin `saldo` as well.)

> saldo builds fine with fints v5, so it shouldn't use fints_4

Changed in https://github.com/NixOS/nixpkgs/compare/4d21579e0ac6e003b60803cd59f3b3e713eb5115..b6759cb075e728884d3c89328ea65b7912696ec0.
