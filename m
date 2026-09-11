From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: inherit license in wrapper
Date: Fri, 11 Sep 2026 06:42:33 +0000
Message-ID: <562151.c5630548614@nixpkgs.nixlore.dev>
In-Reply-To: <562151@nixpkgs.nixlore.dev>
References: <562151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562151#issuecomment-5630548614
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tracking issue

I edited the original PR to link to the very long-existent tracking issue after your original message. I hope that helps to clarify things.

> this derivation should have Nixpkgs' license

This was my original thought as well, but when doing so in previous PRs it was suggested that to do so would be highly misleading to users. After thinking a bit more I think I agree with this point of view, for many packages it is after all what shows prominently on search.nixos.org and other places. That does of course leave the question open of what to do in situations when there are multiple, similarly-important packages in a wrapper, but I don't think that this is one of those cases. In this case postgresql is unambiguously the primary package, and any plugins the user wants to install are discoverable with their own license information in their own ways. (I will also say up-front that I didn't know that postgresql was a program which had a plugin system; at a glance this wrapper looks like any other.)

If you wanted to send another PR with a mechanism to AND all of the plugin licenses together, then you are of course welcome to. I personally won't be, just because it's more effort than I care to take on for a single package at this point, but it's certainly not an intrinsically bad idea.

> why only inherit the license and not other `meta`?

Doing so was suggested in another PR not long ago, but I haven't really evaluated the benefits/drawback of that yet. Did you have any in particular in mind?

(After I post this comment I will be getting off for the night as it's very late here.)
