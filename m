From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] {workflows/lint,ci/github-script}: lint commit messages
Date: Thu, 18 Dec 2025 13:59:17 +0000
Message-ID: <472010.c3670418300@nixpkgs.nixlore.dev>
In-Reply-To: <472010@nixpkgs.nixlore.dev>
References: <472010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472010#issuecomment-3670418300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472010-to-release-25.11 origin/release-25.11
cd .worktree/backport-472010-to-release-25.11
git switch --create backport-472010-to-release-25.11
git cherry-pick -x 081742aea5ab8dcfd74746c17b94ceb876c94059
```
