From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Thu, 19 Mar 2026 17:14:10 +0000
Message-ID: <499333.c4091850849@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4091850849
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have little skin in this game and was only commenting on what I'd expect to see for graylog given their published lifecycle. I also know almost nothing about graylog in nixpkgs.

I'm not sure the point in warning people on unstable, just add to aliases as removed and remove the package. For 25.11, it's up to the maintainers. If 6.3 is drop in compatible, then sure backporting may not be a bad idea. If it has breaking changes, then you could add warnings to aliases.nix, or just accept that we messed up and shipped out of date software and we'll rectify that in a couple months with 26.05 when we force upgrade to 7.x. 

Now's the time to put breaking changes in though. If you want to refactor the module, get it done. :)
