From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Sun, 31 Aug 2025 21:01:22 +0000
Message-ID: <437778.c3240408220@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3240408220
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub usually keeps records of PRs (as it's supposed to) and the commits linked to that PR.

However it's known to garbage collect unreachable commits in a repository, ie. commits that were overwritten after force push. How often GitHub does this, is I don't know. Their policy is vague[^1] and apparently depends on several factors, but I have seen force pushed commits disappearing in projects.

It's always better to cherry pick commits from the main repository instead of a fork. And we should cherry pick the "reachable" commits, as they are inherently protected from even a manual gc (git gc).

[^1]: https://github.blog/engineering/architecture-optimization/scaling-gits-garbage-collection/
