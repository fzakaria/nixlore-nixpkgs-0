From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 314.251030.0 -> 314.251111.0
Date: Fri, 14 Nov 2025 17:20:55 +0000
Message-ID: <461432.c3533784692@nixpkgs.nixlore.dev>
In-Reply-To: <461432@nixpkgs.nixlore.dev>
References: <461432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461432#issuecomment-3533784692
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461432-to-release-25.05 origin/release-25.05
cd .worktree/backport-461432-to-release-25.05
git switch --create backport-461432-to-release-25.05
git cherry-pick -x 881f3b377aeee4c4fa91e9e09bd846d6e43c28d7
```
