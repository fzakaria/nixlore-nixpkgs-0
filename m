From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Wed, 19 Nov 2025 22:14:08 +0000
Message-ID: <463147.c3554837600@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3554837600
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
> When we are creating and merging PRs, the GitHub CI is evaluating things for all major 4 platforms for every push.

Would that be literally every push to the whole of nixpkgs, or only for changes in this package or it's dependencies?

If I set meta.hydraPlatforms to an empty list, that would result in no pulls from hydra, but a pull  from every individual nix user that wants this package, for every upgrade of this package or one of it's dependencies, correct?
So that will make it impossible to block, but will probably lead to much more traffic for upstream, the opposite of what they want.

If no other solution can be found, I will mirror the repo and change the pkg src to point there.
Would that be OK as far as nixpkgs is concerned?
