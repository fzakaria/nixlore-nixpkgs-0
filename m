From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf{,-unwrapped}: Remove grimmauld from maintainers
Date: Thu, 26 Feb 2026 20:00:49 +0000
Message-ID: <475727.c3968897278@nixpkgs.nixlore.dev>
In-Reply-To: <475727@nixpkgs.nixlore.dev>
References: <475727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475727#issuecomment-3968897278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475727-to-release-25.11 origin/release-25.11
cd .worktree/backport-475727-to-release-25.11
git switch --create backport-475727-to-release-25.11
git cherry-pick -x 4525c1a464addb7bfb001540ee776ee4df8fda49
```
