From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-event-stream: 0.5.7 -> 0.7.0, fixes CVE-2026-5190
Date: Sat, 18 Apr 2026 21:49:01 +0000
Message-ID: <510410.c4274624596@nixpkgs.nixlore.dev>
In-Reply-To: <510410@nixpkgs.nixlore.dev>
References: <510410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510410#issuecomment-4274624596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-510410-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-510410-to-staging-25.11
git switch --create backport-510410-to-staging-25.11
git cherry-pick -x a053d33da81c9ac93afc1644be1b3b7cb6b2f6bb
```
