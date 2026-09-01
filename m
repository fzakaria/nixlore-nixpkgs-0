From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netassert: 2.1.6 -> 2.1.7
Date: Tue, 01 Sep 2026 16:52:43 +0000
Message-ID: <558466.c5497398736@nixpkgs.nixlore.dev>
In-Reply-To: <558466@nixpkgs.nixlore.dev>
References: <558466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558466#issuecomment-5497398736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558466-to-release-26.05 origin/release-26.05
cd .worktree/backport-558466-to-release-26.05
git switch --create backport-558466-to-release-26.05
git cherry-pick -x de82333b2f2607a4938347474d927c8f9bef611d
```
