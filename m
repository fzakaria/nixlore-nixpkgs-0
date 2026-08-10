From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: various update
Date: Mon, 10 Aug 2026 12:32:30 +0000
Message-ID: <551045.c5240288134@nixpkgs.nixlore.dev>
In-Reply-To: <551045@nixpkgs.nixlore.dev>
References: <551045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551045#issuecomment-5240288134
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551045-to-release-26.05 origin/release-26.05
cd .worktree/backport-551045-to-release-26.05
git switch --create backport-551045-to-release-26.05
git cherry-pick -x 232594377388c8653560d53a61583c8f3ef7bd76
```
