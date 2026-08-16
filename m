From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hqplayer-desktop: 5.16.2-43 -> 6.0.2-3
Date: Sun, 16 Aug 2026 09:57:19 +0000
Message-ID: <553185.c5306852709@nixpkgs.nixlore.dev>
In-Reply-To: <553185@nixpkgs.nixlore.dev>
References: <553185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553185#issuecomment-5306852709
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you don't do the darwin part it and make the package linux only.
Since there is no maintainer (and I consider @lovesegfault not to be maintainer as they haven't responded at all in the 5 months the drop pr has been open for) that can test the software on MacOS.
A complicated (huuge custom installPhase) breakage-prone proprietary package like this in my opinion can't reasonably maintained for architectures the maintainers don't have access to.

If you insist tho you can ping @ nixos/darwin-maintainers to test your changes or help with darwin build fixes.
The team exists to help maintainers without darwin access and is supposed to be pinged like that, so don't be shy.
