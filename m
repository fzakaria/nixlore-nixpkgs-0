From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nh3: 0.3.7 -> 0.3.8
Date: Tue, 08 Dec 2026 19:19:35 +0000
Message-ID: <599531.c7528350832@nixpkgs.nixlore.dev>
In-Reply-To: <599531@nixpkgs.nixlore.dev>
References: <599531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599531#issuecomment-7528350832
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-599531-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-599531-to-staging-26.05
git switch --create backport-599531-to-staging-26.05
git cherry-pick -x 9fb8b05b2ce5ecb08f98d8507bd243cc3c7bc07d
```
