From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Mon, 10 Aug 2026 19:57:30 +0000
Message-ID: <498631.c5245275364@nixpkgs.nixlore.dev>
In-Reply-To: <498631@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#issuecomment-5245275364
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Fewer dependencies" is not a good reason. If a dependency is large (like GTK), reducing closure size by a not insignificant amount _is_ a good reason and while I still don't agree with keeping it disabled by default I can at least accept that there is a logical reason for doing so. But avahi is _small_; if you're running a system where the difference between bringing avahi in and keeping it out matters, then you can set the option we provide and build it yourself. I wouldn't even be opposed to a `direwolfMinimal` package so we can provide prebuilt binaries.
> 
> I will be submitting a follow-up PR to move this back to the sensible default once this is merged.

`cups` has a similar default option in nixpkgs: https://github.com/NixOS/nixpkgs/blob/cbfa1f164dbefcd5c2053883a8519bea965283b2/pkgs/by-name/cu/cups/package.nix#L20
