From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt_12: 12.2.0 -> 12.2.1
Date: Mon, 23 Nov 2026 15:58:43 +0000
Message-ID: <588900.c7106415210@nixpkgs.nixlore.dev>
In-Reply-To: <588900@nixpkgs.nixlore.dev>
References: <588900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588900#issuecomment-7106415210
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-588900-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-588900-to-staging-26.05
git switch --create backport-588900-to-staging-26.05
git cherry-pick -x 28e115de16af49a74d3752093e8be460f8da9036
```
