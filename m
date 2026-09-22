From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Tue, 22 Sep 2026 14:05:35 +0000
Message-ID: <565441.c5777973877@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5777973877
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think instead of adding the team to `meta.teams` in packages, it's probably better to just use this team as one to ping when a package is outdated/broken, etc. This is a broad team in concept and there's hundreds of packages that could apply to "gaming" in nixpkgs. Like, I love Dink Smallwood, but there's realistically gonna be tons of emails every week if we add the team to packages. I think it'd be more effective as a 'swarm team' to get something through and future-proofed for the bot to handle updates. The team should ensure that the automation is handling most of it and we intervene when needed.

I've been in the GIS group for a while now, and while there are a lot of emails, it's pretty easy to filter out the ones I'm not interested in. Conversely, pinging the team means more chances for serendipity, where someone discovers something they might be uniquely well positioned to help with, commonalities between packages, and the like. tl;dr I'm in favour of adding the team to `meta.teams`.
