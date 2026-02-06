From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2: update all packages
Date: Fri, 06 Feb 2026 21:19:35 +0000
Message-ID: <487614.c3862610437@nixpkgs.nixlore.dev>
In-Reply-To: <487614@nixpkgs.nixlore.dev>
References: <487614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487614#issuecomment-3862610437
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that nextcloud prefers single PRs: https://github.com/NixOS/nixpkgs/pull/480359. Both options would be fine for me (slightly preferring single PRs). Do you have a preference?

Personally I'm also fine with either, but the laziness factor of a single PR does probably outweigh having to do a few cherry picks here and there...

> PS: Maybe we can avoid issues with automatic updates if we mention the names of all packages in the PR title like nextcloud does

Even ignoring readability, I'm not sure github even allows PR titles that long: `rke2_1_32: v1.32.11+rke2r1 -> v1.32.11+rke2r3, rke2_1_33: v1.33.7+rke2r1 -> v1.33.7+rke2r3, rke2_1_34: v1.34.3+rke2r1 -> v1.34.3+rke2r3, rke2_1_35: v1.35.0+rke2r1 -> v1.35.0+rke2r3`

Maybe we could just disable automatic updates altogether for now, at least while K3s/RKE2 have active maintainers? Not sure how you have things set up, but I'm also subscribed to the RSS feed for new tags of both so there should be a pretty low chance of anything being missed.

That, or we could just wait a week or so after each release for the bot to do its thing and only create manual PRs if it fails.
