From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Tue, 07 Oct 2025 14:58:32 +0000
Message-ID: <443046.c3377310350@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3377310350
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are backports going to be handled?

For periodic merges (master -> staging-next -> staging / haskell-updates) and backports, we need the right infrastructure - that's included in what I mentioned in https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3351702852. We then just need to essentially recreate the same PR on release-25.05.

> E.g. do we still need a verifier for transformations not affecting calculated `meta` attributes?

I'm not sure. I feel pretty confident in this approach not changing anything else randomly. It would be in general good for all kinds of meta refactors, but I probably wouldn't block on it here.
