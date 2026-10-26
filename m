From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.7.0 -> 2.7.1
Date: Mon, 26 Oct 2026 21:37:55 +0000
Message-ID: <579059.c6427947437@nixpkgs.nixlore.dev>
In-Reply-To: <579059@nixpkgs.nixlore.dev>
References: <579059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579059#issuecomment-6427947437
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579059-to-release-26.05 origin/release-26.05
cd .worktree/backport-579059-to-release-26.05
git switch --create backport-579059-to-release-26.05
git cherry-pick -x c2890e0f81269c43bffd531cc72149ee83d61d33
```
