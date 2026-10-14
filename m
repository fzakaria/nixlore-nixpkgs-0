From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.11.1 -> 26.12.0
Date: Wed, 14 Oct 2026 21:52:09 +0000
Message-ID: <574040.c6179297235@nixpkgs.nixlore.dev>
In-Reply-To: <574040@nixpkgs.nixlore.dev>
References: <574040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574040#issuecomment-6179297235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574040-to-release-26.05 origin/release-26.05
cd .worktree/backport-574040-to-release-26.05
git switch --create backport-574040-to-release-26.05
git cherry-pick -x d43114f5b2f89716be3b7f99923745224cd26c44
```
