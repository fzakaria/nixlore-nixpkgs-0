From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Thu, 06 Nov 2025 20:15:12 +0000
Message-ID: <455710.c3499226433@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#issuecomment-3499226433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently joined the maintainers and owners requests, which were limited at 10 each before. Now they are limited at a combined 15. This PR triggers requests for 11 maintainers - these would have been suppressed before, but are not anymore.

These packages here will all have in common, that they have one of the attributes that is used to lookup maintainers defined in the other touched file `all-packages.nix`. I just checked the first example: `openocd-rp2040` has its `src` defined in `all-packages.nix`, which is 100% an anti-pattern and is causing these pings.

This needs to be fixed for each of the involved packages.
