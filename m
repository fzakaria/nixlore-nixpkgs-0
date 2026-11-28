From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat10: 10.1.61 -> 10.1.62
Date: Sat, 28 Nov 2026 10:45:16 +0000
Message-ID: <594325.c7238099997@nixpkgs.nixlore.dev>
In-Reply-To: <594325@nixpkgs.nixlore.dev>
References: <594325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594325#issuecomment-7238099997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594325-to-release-26.05 origin/release-26.05
cd .worktree/backport-594325-to-release-26.05
git switch --create backport-594325-to-release-26.05
git cherry-pick -x 2f0e746c3c35e30774352d9fa0059a02f8415cbf
```
