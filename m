From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix darwin crashes when dealing with unicode filenames
Date: Fri, 14 Aug 2026 12:46:10 +0000
Message-ID: <540166.c5293440439@nixpkgs.nixlore.dev>
In-Reply-To: <540166@nixpkgs.nixlore.dev>
References: <540166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540166#issuecomment-5293440439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-540166-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-540166-to-staging-26.05
git switch --create backport-540166-to-staging-26.05
git cherry-pick -x 8faec7a14645ab696e6631426e2cc4d915ae1202
```
