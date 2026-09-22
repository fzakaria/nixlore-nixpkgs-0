From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Tue, 22 Sep 2026 13:16:35 +0000
Message-ID: <565441.c5777219020@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5777219020
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think instead of adding the team to `meta.teams` in packages, it's probably better to just use this team as one to ping when a package is outdated/broken, etc. This is a broad team in concept and there's hundreds of packages that could apply to "gaming" in nixpkgs. Like, I love Dink Smallwood, but there's realistically gonna be tons of emails every week if we add the team to packages. I think it'd be more effective as a 'swarm team' to get something through and future-proofed for the bot to handle updates. The team should ensure that the automation is handling most of it and we intervene when needed.

The hard part is making sure we're not falling behind on updates, testing to make sure nothing is broken, and making sure the package is up to snuff. One on my radar is `exult`, which is drastically unmaintained and missing tons of features compared to the flatpak version. Stuff like that should be what this team addresses. We should probably get a lay of the land of what's already out there and how much of it is not in an ideal state.
