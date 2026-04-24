From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.82.3 -> 1.83.7
Date: Fri, 24 Apr 2026 03:11:30 +0000
Message-ID: <512630.c4310364125@nixpkgs.nixlore.dev>
In-Reply-To: <512630@nixpkgs.nixlore.dev>
References: <512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512630#issuecomment-4310364125
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512630-to-release-25.11 origin/release-25.11
cd .worktree/backport-512630-to-release-25.11
git switch --create backport-512630-to-release-25.11
git cherry-pick -x 7c5d06dee06ded969d8f60faf07d6dd21fb69a35
```
