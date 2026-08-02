From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sun, 02 Aug 2026 09:27:04 +0000
Message-ID: <547964.c5156849394@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5156849394
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the insight @alerque.

If it's an optional dependency of `ldoc`, let's remove `markdown` from the dependencies for now, but not from the package set, in case someone still needs it. 

> I've known for a while that LDoc needed to port to a fresher Markdown parser.

There's a [libcmark wrapper](https://luarocks.org/modules/jgm/cmark) that appears to be maintained. Perhaps that would be a good alternative.
