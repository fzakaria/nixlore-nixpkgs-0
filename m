From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-attrpaths-superset: remove __attrsFailEvaluation
Date: Thu, 24 Jul 2025 19:46:16 +0000
Message-ID: <428015.c3114722718@nixpkgs.nixlore.dev>
In-Reply-To: <428015@nixpkgs.nixlore.dev>
References: <428015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428015#issuecomment-3114722718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428015-to-release-25.05 origin/release-25.05
cd .worktree/backport-428015-to-release-25.05
git switch --create backport-428015-to-release-25.05
git cherry-pick -x 4ad7d21c88aab7269e7959dc56c2808c6fda0c09 59233ecd0d0d701b7ee481e04457f2beae4ed03d
```
