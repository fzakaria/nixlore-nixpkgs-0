From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapFirefox: add wrapped executable in $out/bin on macOS
Date: Sat, 18 Jul 2026 04:35:13 +0000
Message-ID: <539466.c5009919287@nixpkgs.nixlore.dev>
In-Reply-To: <539466@nixpkgs.nixlore.dev>
References: <539466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539466#issuecomment-5009919287
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just better, it's the official way to start .apps on MacOS: via `open` (or `Launchpad` and similar launchers). I know some darwin derivations do install these wrappers (perhaps to mimic Linux builds?), but I don't see what it delivers that `open <name-of-bundle>` does not. I will close it, but if you feel strong about it, please reopen and we can continue the discussion.
