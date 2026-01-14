From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop urandom
Date: Wed, 14 Jan 2026 17:11:49 +0000
Message-ID: <480085.c3750635271@nixpkgs.nixlore.dev>
In-Reply-To: <480085@nixpkgs.nixlore.dev>
References: <480085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480085#issuecomment-3750635271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No [pull requests](https://github.com/NixOS/nixpkgs/pulls?q=author%3Aurandom2) since 2024, no [comments](https://github.com/NixOS/nixpkgs/pulls?q=commenter%3Aurandom2) since 2024.

The important metric is the number of missed review requests / pings. Some maintainers have not contributed in years, but have also not been requested for review in years. In these cases - I wouldn't count them inactive. In this case, they have responded to 0 out of 135 review requests between June and November (the last time I looked). So yes, absolutely a candidate for removal.

> @NixOS/nixpkgs-core [...] I'd like your input:

Not really something for the core team to decide. Our policy is to jump in and help make decisions if local consensus can't be reached - which is not the case here, yet. Thus, I suggest you just create the relevant PRs how you see best fit and let the usual review process happen.

Nonetheless, I took a quick look at these:

> dockstarter: Not updated in nixpkgs in years. As this deals with "easy setup with Docker", it is probably not used and can be removed

I wouldn't remove it on the grounds of not being "nix-y" enough - a lot of software in Nixpkgs is not. But it's quite outdated indeed, so I guess it could be removed, yes.

> linx-server: unmaintained webserver software. Upstream mentions more active forks, but this needs more digging. Removal?

It seems like the package is already building the most popular of these forks. It still builds, so I don't really see a reason to remove right now.
