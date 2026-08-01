From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: disable tests on loongarch
Date: Sat, 01 Aug 2026 04:40:35 +0000
Message-ID: <547870.c5149832975@nixpkgs.nixlore.dev>
In-Reply-To: <547870@nixpkgs.nixlore.dev>
References: <547870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547870#issuecomment-5149832975
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547870-to-release-26.05 origin/release-26.05
cd .worktree/backport-547870-to-release-26.05
git switch --create backport-547870-to-release-26.05
git cherry-pick -x 30e4c6ce1ad7bd8f6630edcc88fc325133927aa0
```
