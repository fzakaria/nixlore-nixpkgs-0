From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: 5.4 -> 5.4.1
Date: Tue, 06 Oct 2026 19:30:14 +0000
Message-ID: <570874.c6023911165@nixpkgs.nixlore.dev>
In-Reply-To: <570874@nixpkgs.nixlore.dev>
References: <570874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570874#issuecomment-6023911165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570874-to-release-26.05 origin/release-26.05
cd .worktree/backport-570874-to-release-26.05
git switch --create backport-570874-to-release-26.05
git cherry-pick -x 21a0765eee48def24ac868520ffc99bea8256c54
```
