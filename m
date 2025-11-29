From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preload: Not doing anything?
Date: Sat, 29 Nov 2025 14:53:54 +0000
Message-ID: <465407.c3591730713@nixpkgs.nixlore.dev>
In-Reply-To: <465407@nixpkgs.nixlore.dev>
References: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407#issuecomment-3591730713
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are [some "users"](https://github.com/search?q=lang%3Anix+preload.enable&type=code), but the point is that even if they have it enabled, they are simply doing it because a tutorial told them to; I would posit that no one has this working, as getting it working would require fixing both the package and the module. Even worse, the fact that it doesn't work is mostly invisible, because there's no error resulting from the misconfiguration.

If you want to add the successor as a package and are willing to maintain the module as well to ensure that it works, I don't think anyone would object - it's the lack of maintenance that IMO is the biggest concern.


EDIT: also, the successor seems to be vibe-coded (e.g. https://github.com/arunanshub/preload-rs/pull/159) so I'm not sure even that will work well.
