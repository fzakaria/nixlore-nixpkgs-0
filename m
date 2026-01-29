From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop shamilton
Date: Thu, 29 Jan 2026 21:45:15 +0000
Message-ID: <482468.c3820565571@nixpkgs.nixlore.dev>
In-Reply-To: <482468@nixpkgs.nixlore.dev>
References: <482468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482468#issuecomment-3820565571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482468-to-release-25.11 origin/release-25.11
cd .worktree/backport-482468-to-release-25.11
git switch --create backport-482468-to-release-25.11
git cherry-pick -x d7d3b10538a003fd635d191ee0af3035625059eb
```
