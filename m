From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Wed, 12 Nov 2025 22:53:36 +0000
Message-ID: <450330.c3524233038@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330#issuecomment-3524233038
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because 25.05 is on 1.0.0 currently, so there's a merge conflict. The solution is to cherry-pick the upgrades that happened in between, then the new one. I'll do so, and then a committer can merge it.

(The alternate way, which would allow a maintainer to merge it if this package was in `pkgs/by-name`, would be to apply the backport release-25.05 label to the oldest unbackported update, merge that, and then repeat. But that's not worth the trouble here, because a committer would need to merge anyways.)
