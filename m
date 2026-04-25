From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 20:47:03 +0000
Message-ID: <480196.c4320522449@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#issuecomment-4320522449
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect there is still plenty of typos and other issues, but at least this does eval now.

commit ordering:
- updates to qt6
- disabling of remaining optional webengine users
- drop of remaining webengine users
- drop webengine itself

I am willing to remove the webengine drop commit and leave it in a state of perpetual `knownVulnerabilities` if necessary - it seems that is what we did for `qt5.qtwebkit`. I would however prefer dropping it outright.

A few of the packages being dropped here have newer versions or are working on qt6 upgrades. I tried to update those that semed easy enough, but some others are giving me issues. Frankly, i don't care enough about carrying literally everything. If there is a real interest to keep those packages, anyone is free to add an updated version back.

Currently i expect plenty of typos and other weirdness in the aliases, i am not quite sure how to best express the qt5 webengine drop in a very short message, input would be appreciated.

And thanks to @emilazy who reminded me to finish this before freeze :heart:
