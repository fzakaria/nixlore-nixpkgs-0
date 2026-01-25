From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hx: init at 0.4.2
Date: Sun, 25 Jan 2026 16:46:46 +0000
Message-ID: <483671.c3796930660@nixpkgs.nixlore.dev>
In-Reply-To: <483671@nixpkgs.nixlore.dev>
References: <483671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483671#issuecomment-3796930660
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! ✨

Please consider the following questions before adding a new package (from [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/32a1561a8b5b2f8d860fa4d3d7ed861f0c3dcb6e/pkgs/README.md#quick-start-to-adding-a-package)):

- Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
- How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

Looking at the upstream repository, it doesn't seem to be very popular yet. Also, the first release was only 10 days ago.

Considering that you don't use Nix yourself locally (and therefore I'm assuming you also won't be using the package you're proposing to add locally), why do you want to add this package to nixpkgs?

Edit: Beat me to the punch, thanks @ethancedwards8!
