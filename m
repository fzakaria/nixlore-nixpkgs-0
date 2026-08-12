From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pictogrep: init at 0.4.2
Date: Wed, 12 Aug 2026 21:25:14 +0000
Message-ID: <551956.r4921259322@nixpkgs.nixlore.dev>
In-Reply-To: <551956@nixpkgs.nixlore.dev>
References: <551956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551956#pullrequestreview-4921259322
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just squash the second and third commits into one init commit if you'd like.  Besides that, the Nix code seems fine, but I'm not sure that this package is mature enough for distribution in Nixpkgs yet.  A couple of good rules of thumb for this can be found in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):
>Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

>How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

It looks like this project is currently a little under a week old, and that there have been 8 versioned releases in the past 48 hours.  It might not be a bad idea to wait a little while before adding this package to see if it gains a wider audience and to let the release cycle become more stable.
