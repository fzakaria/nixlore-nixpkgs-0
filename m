From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 17.0.0 -> 17.0.1
Date: Fri, 19 Sep 2025 09:03:51 +0000
Message-ID: <437908.c3311353897@nixpkgs.nixlore.dev>
In-Reply-To: <437908@nixpkgs.nixlore.dev>
References: <437908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437908#issuecomment-3311353897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-437908-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-437908-to-staging-25.05
git switch --create backport-437908-to-staging-25.05
git cherry-pick -x 5b7168b83d4de0045520131596936e3f4f4ae1b1
```
