From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Sun, 31 Aug 2025 10:20:15 +0000
Message-ID: <437778.c3240026593@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3240026593
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the PR was squash merged meaning all other commits in the PR have been squashed into one. 

The actual commit in master is https://github.com/opensearch-project/opensearch-py/commit/156dfb93818c3169e5c6a90d48c83e3b586b9f81. PR commits could be garbage collected soon. 

Since the actual merged commit (not a merge commit) is https://github.com/opensearch-project/opensearch-py/commit/156dfb93818c3169e5c6a90d48c83e3b586b9f81, we should use that.

However as I see it, this commit also contains a dependency version bump, let's see if the build still successes with it, else we might need to vendor the patch with only the build fixing changes (not the version bump).
