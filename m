From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Wed, 12 Nov 2025 17:36:26 +0000
Message-ID: <450330.c3523109450@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330#issuecomment-3523109450
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-25.05
> git worktree add -d .worktree/backport-450330-to-release-25.05 origin/release-25.05
> cd .worktree/backport-450330-to-release-25.05
> git switch --create backport-450330-to-release-25.05
> git cherry-pick -x a0d07454dfd46d18524261e0879d449482f517ab
> ```

Hm. Never seen this before. How would one deal with an issue like this - would I have to defer to a Nixpkgs committer?
