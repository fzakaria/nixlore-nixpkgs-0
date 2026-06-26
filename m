From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: 0.31.0 -> 0.31.1
Date: Fri, 26 Jun 2026 19:10:31 +0000
Message-ID: <535734.c4812653934@nixpkgs.nixlore.dev>
In-Reply-To: <535734@nixpkgs.nixlore.dev>
References: <535734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535734#issuecomment-4812653934
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535734-to-release-26.05 origin/release-26.05
cd .worktree/backport-535734-to-release-26.05
git switch --create backport-535734-to-release-26.05
git cherry-pick -x 597cfcfccb1a9bff50f7398344312ce3883542b2
```
