From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: use lua5_3_compat instead of lua5_3
Date: Wed, 27 Aug 2025 05:29:25 +0000
Message-ID: <436931.r3158307028@nixpkgs.nixlore.dev>
In-Reply-To: <436931@nixpkgs.nixlore.dev>
References: <436931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436931#pullrequestreview-3158307028
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thank you for noticing that incompatibility!

It might be better long-run to try and only build with the vendered deps, but last time that led to SDL2 breaking and I couldn't figure out a quick fix there.

I think kinda handling things on a case-by-case basis, like this PR, is probably the most pragmatic option.
The alternative would be doing more upstream work to ensure their vendored stuff all builds in nixpkgs correctly, and keeping up with that for each breakage... which seems like a good option if anyone has time to devote to it.
I'm not volunteering myself for it.

Reviewed-by: euank <euank@users.noreply.github.com>
