From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: Add dependency on fuse3
Date: Mon, 15 Jun 2026 13:29:52 +0000
Message-ID: <531622.c4708429895@nixpkgs.nixlore.dev>
In-Reply-To: <531622@nixpkgs.nixlore.dev>
References: <531622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531622#issuecomment-4708429895
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531622-to-release-26.05 origin/release-26.05
cd .worktree/backport-531622-to-release-26.05
git switch --create backport-531622-to-release-26.05
git cherry-pick -x 9ff193b858b6aa3fac48dee1b813e0bf19a7b532
```
