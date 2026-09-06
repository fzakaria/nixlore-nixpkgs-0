From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Sun, 06 Sep 2026 01:25:23 +0000
Message-ID: <559623.c5556059794@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5556059794
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well personally as a user I'd expect the regular audacity package to be the latest one while still having `audicity_3` if i really want the old version. But that's just my opinion obviously if u don't like it or if other maintainers prefer ur way then yea having `audacity_4` is fine too

Take a look at the recent changes, if you get the chance. Basically, `.#audacity_3` resolves to `.#audacity` as it stands before this PR lands. `.#audacity` is now an alias to `.#audacity_4`. And, so, of course, we also introduce `.#audacity_4`, now, too.
