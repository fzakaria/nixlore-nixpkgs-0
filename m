From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: validate `extraApps` nextcloud version support
Date: Thu, 29 Oct 2026 13:42:05 +0000
Message-ID: <574937.c6498302420@nixpkgs.nixlore.dev>
In-Reply-To: <574937@nixpkgs.nixlore.dev>
References: <574937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574937#issuecomment-6498302420
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not 100% sold, because you can just check the app compatibility before updating it, like nc4nix already does for the apps in nixpkgs, even if you manually add your own apps.

That's kinda saying "just don't make any mistakes", right? I think checking invalid configurations before they hit the target machine (as much as reasonably possible) is a nice advantage of nix

> The code looks fine to me, so we can merge it as there are no downsides 🤷‍♀️

OK, thanks, I'll merge now then. LMK if any issues with it turn up.
