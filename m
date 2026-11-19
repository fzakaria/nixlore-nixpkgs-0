From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imapclient: 4.1.0 -> 4.3.0
Date: Thu, 19 Nov 2026 20:10:39 +0000
Message-ID: <590243.c7020913342@nixpkgs.nixlore.dev>
In-Reply-To: <590243@nixpkgs.nixlore.dev>
References: <590243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590243#issuecomment-7020913342
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590243-to-release-26.05 origin/release-26.05
cd .worktree/backport-590243-to-release-26.05
git switch --create backport-590243-to-release-26.05
git cherry-pick -x a378ff3641e2402e4ab446a1dbd69a4e2eee593b
```
