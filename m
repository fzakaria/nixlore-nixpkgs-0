From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Mon, 26 Jan 2026 05:06:04 +0000
Message-ID: <483493.c3797914899@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3797914899
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done! (i think) thank you so much for all the advice! I'll clean up the commits a bit when this is fully ready, is there anything else to consider functionality-wise you can think of?

My last little thought was if we wanted something for latex fonts, since those use a strange format, we could have a "tex" output (for handling something like `libertine`) If we're being literal to the output structure this should probably only hold .enc and .map, but type1 .pfb aren't really used anywhere else at this point, so I feel it's probably safe to lump them together if we do create yet another output. At the same time, I don't know just yet if we have enough to bother, we could just `postInstall` the extras. I'll try a few things and push up an example if I come up with anything clever.

EDIT: another trivial question, is noUnpackFonts a sensible name for that attr? I just took it from the old PR but it seems like `dontXYZ` is a common thing also, idk if one or the other is preferred now.

Thanks for bearing with me everyone :heart: I'm learning as I go and trying to think of stuff as I test out more migrations.
