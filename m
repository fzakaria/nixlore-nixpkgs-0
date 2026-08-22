From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Sat, 22 Aug 2026 04:37:41 +0000
Message-ID: <549241.c5377907230@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5377907230
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the wrong fix. It can cause multiple issues because it filters out packages by pname after the fact, while pname is not a reliable key to index drvs by and this can lead to strange and hard-to-debug errors. It's also just very brittle.
> 
> I think we should fix this at the source instead by no longer adding `system.path` to `dbus.packages`. We don't do this for systemd or udev either, those require explicit addition of packages by a module, and I think we should do the same for dbus.

I think so too, but I wasn't certain, so thank you very much for your comment.
