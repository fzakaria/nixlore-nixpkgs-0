From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 1.5.0 -> 1.6.0
Date: Sat, 13 Sep 2025 22:00:14 +0000
Message-ID: <442613.c3288886751@nixpkgs.nixlore.dev>
In-Reply-To: <442613@nixpkgs.nixlore.dev>
References: <442613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442613#issuecomment-3288886751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442613-to-release-25.05 origin/release-25.05
cd .worktree/backport-442613-to-release-25.05
git switch --create backport-442613-to-release-25.05
git cherry-pick -x 1232ef725eb06151370f22f779f7428d6738648c
```
