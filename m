From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix cross compilation
Date: Fri, 05 Jun 2026 17:32:20 +0000
Message-ID: <526197.c4633941697@nixpkgs.nixlore.dev>
In-Reply-To: <526197@nixpkgs.nixlore.dev>
References: <526197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526197#issuecomment-4633941697
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526197-to-release-25.11 origin/release-25.11
cd .worktree/backport-526197-to-release-25.11
git switch --create backport-526197-to-release-25.11
git cherry-pick -x bbe694f8ea6f47bdff43000d3aa7aa0a590892f2
```
