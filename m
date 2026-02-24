From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Tue, 24 Feb 2026 19:13:28 +0000
Message-ID: <487081.c3954200599@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3954200599
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops. That should work but this is more complete (I inadvertently left out a setsid that I removed when testing)

That looks to improve matters.  I'm back to seeing intermittent failures (that, alas, I do not understand) in `./tests/cp/sparse-to-pipe.sh` rather than every time dying as per above, which is a step in the right direction. :)
