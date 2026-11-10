From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store: 2.44.5 -> 2.44.7
Date: Tue, 10 Nov 2026 09:37:30 +0000
Message-ID: <585994.c6763989280@nixpkgs.nixlore.dev>
In-Reply-To: <585994@nixpkgs.nixlore.dev>
References: <585994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585994#issuecomment-6763989280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585994-to-release-26.05 origin/release-26.05
cd .worktree/backport-585994-to-release-26.05
git switch --create backport-585994-to-release-26.05
git cherry-pick -x d6b08175364f4df06f3a549c29a9920bfc8172dd
```
