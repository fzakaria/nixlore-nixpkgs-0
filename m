From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tome2 (just needs an updated hash!)
Date: Thu, 04 Sep 2025 21:31:05 +0000
Message-ID: <440230.c3255793476@nixpkgs.nixlore.dev>
In-Reply-To: <440230@nixpkgs.nixlore.dev>
References: <440230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440230#issuecomment-3255793476
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure it's tome2, not ncurses (or Firefox, which is also in your log output 😄).
However, _how_ did it change?
My last `nixos-rebuild switch --upgrade-all` happened at 2025-09-03 09:15 UTC, and it succeeded. Therefore whatever it was, it happened within the last couple of days.

Did ToME2 repo change (force-push to master, history rewrite or something)? no, I had an old copy of the Git repo in my machine (haven't updated it in a long time). It does not differ from the upstream.
Did NixOS hashing logic change? Highly unlikely, it'd mean a massive update and more breakage than just tome2.

No idea. Anyway, would you like to do the honors with the hash?
