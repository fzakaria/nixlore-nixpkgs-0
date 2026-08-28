From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-camo: 2.7.5 -> 2.7.6
Date: Fri, 28 Aug 2026 15:46:27 +0000
Message-ID: <557278.c5454610498@nixpkgs.nixlore.dev>
In-Reply-To: <557278@nixpkgs.nixlore.dev>
References: <557278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557278#issuecomment-5454610498
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557278-to-release-26.05 origin/release-26.05
cd .worktree/backport-557278-to-release-26.05
git switch --create backport-557278-to-release-26.05
git cherry-pick -x 83ca1848a82414f46b3485089b73ca69f1653870
```
