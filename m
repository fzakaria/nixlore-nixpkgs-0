From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] maintainers/github-teams.json: Automated sync
Date: Tue, 16 Dec 2025 03:36:54 +0000
Message-ID: <471207.c3658583292@nixpkgs.nixlore.dev>
In-Reply-To: <471207@nixpkgs.nixlore.dev>
References: <471207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471207#issuecomment-3658583292
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-471207-to-release-25.05 origin/release-25.05
cd .worktree/backport-471207-to-release-25.05
git switch --create backport-471207-to-release-25.05
git cherry-pick -x 4843fd5379a1856a233145207c5cae16d23b6d3e
```
