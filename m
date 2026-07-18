From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Sat, 18 Jul 2026 01:46:25 +0000
Message-ID: <542443.c5009269222@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#issuecomment-5009269222
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think passing `pkgs` like this is discouraged for splicing (?) reasons.
> 
> look at anki and ankiAddons for an example of a constructed package set like this

Fixed, ~but for some reason, now, the single layout passthru functions tests all fail. Not all checksums are wrong, but it seems that always at least one is wrong. I think this is going to be hard to debug~. And now, it works ????

I also understand and know nothing about splicing, but am curious. Is it related to cross compiling ?
