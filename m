From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Mon, 10 Aug 2026 20:35:10 +0000
Message-ID: <498631.c5245663262@nixpkgs.nixlore.dev>
In-Reply-To: <498631@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#issuecomment-5245663262
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea, that still has avahi enabled by default. It just _also_ handles the situation where it's manually removed gracefully. The `package ? null` syntax in a `callPackage` will mean that if `package` exists, it will be passed, and if it doesn't, `null` will be passed. `avahi` does exist, so it gets passed by default. I also know this because I rely on CUPS's mDNS/avahi integration, which does work.

yep, `direwolf` now been enabled by default to align
