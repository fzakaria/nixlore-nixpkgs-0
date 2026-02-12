From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authsock-filter: init at 0.1.39
Date: Thu, 12 Feb 2026 11:13:44 +0000
Message-ID: <478393.r3790225327@nixpkgs.nixlore.dev>
In-Reply-To: <478393@nixpkgs.nixlore.dev>
References: <478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478393#pullrequestreview-3790225327
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a few small suggestions.

Otherwise this package might be more suitable for [NUR](https://github.com/nix-community/NUR) as the nixpkgs guidelines [suggest](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) avoiding packages that are likely to be useful to only a very small audience:
> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

I don't know how strictly maintainers enforce this, so it would be good to get input from someone more familiar with nixpkgs.
