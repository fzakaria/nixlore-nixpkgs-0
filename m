From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit_3_14: 3.14.4 -> 3.14.5
Date: Fri, 06 Nov 2026 10:54:38 +0000
Message-ID: <583430.c6683181678@nixpkgs.nixlore.dev>
In-Reply-To: <583430@nixpkgs.nixlore.dev>
References: <583430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583430#issuecomment-6683181678
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583430-to-release-26.05 origin/release-26.05
cd .worktree/backport-583430-to-release-26.05
git switch --create backport-583430-to-release-26.05
git cherry-pick -x 9bea79ac10828923907c0689873df9136b86d659
```
