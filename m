From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.6.0 -> 2.7.0
Date: Sat, 03 Oct 2026 02:19:58 +0000
Message-ID: <569572.c5964535805@nixpkgs.nixlore.dev>
In-Reply-To: <569572@nixpkgs.nixlore.dev>
References: <569572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569572#issuecomment-5964535805
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569572-to-release-26.05 origin/release-26.05
cd .worktree/backport-569572-to-release-26.05
git switch --create backport-569572-to-release-26.05
git cherry-pick -x ab1e19c13b9b3b909ee739ee1e5340e4fd20cc5b
```
