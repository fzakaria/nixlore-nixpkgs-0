From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock-launcher: 0.1.13-hotfix-2 -> 0.1.14-2
Date: Mon, 04 Aug 2025 23:00:33 +0000
Message-ID: <430972.c3152704698@nixpkgs.nixlore.dev>
In-Reply-To: <430972@nixpkgs.nixlore.dev>
References: <430972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430972#issuecomment-3152704698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430972-to-release-25.05 origin/release-25.05
cd .worktree/backport-430972-to-release-25.05
git switch --create backport-430972-to-release-25.05
git cherry-pick -x 710e0d522ddbcf0e94bff1b945edac76f69ed8a9
```
