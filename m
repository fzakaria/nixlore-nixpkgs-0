From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfetch: init at 0.5.4
Date: Fri, 14 Aug 2026 21:06:30 +0000
Message-ID: <552407.r4941146650@nixpkgs.nixlore.dev>
In-Reply-To: <552407@nixpkgs.nixlore.dev>
References: <552407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552407#pullrequestreview-4941146650
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi TrueWulf, thanks for making your first PR in Nixpkgs!  Overall, the code here is solid, but I do see a more practical concern- [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) lays out a couple of good rules of thumb for adding packages to Nixpkgs:
>Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

>How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

Seeing that the first public commits to this project were made yesterday, I'm not sure that this package is ready for Nixpkgs distribution.  That's not to say it doesn't belong here, but it might not hurt to give it some time to let the development cycle become more stable and to let the package gain more users.  At present, the [Nix User Repository](https://github.com/nix-community/NUR) (similar to Arch's AUR) might be a more suitable location for this package.  Please let me know if you have any other questions or concerns.
