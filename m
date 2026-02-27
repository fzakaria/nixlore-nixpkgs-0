From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Fri, 27 Feb 2026 23:53:55 +0000
Message-ID: <478074.c3975764107@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3975764107
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found `nixpkgs-review` and through it noticed that:
* I had forgotten to expose `fints_4` into `python3Packages`
* `saldo` was also affected, so I also pinned that
* `pkgs/servers/home-assistant/` has a "component" that depends on `fints`, but to pin that, too, I'll need more time -- it was not immediately obvious to me where a good place for a pin would be.
