From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned.json: update
Date: Sat, 26 Sep 2026 15:40:55 +0000
Message-ID: <566326.c5847559833@nixpkgs.nixlore.dev>
In-Reply-To: <566326@nixpkgs.nixlore.dev>
References: <566326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566326#issuecomment-5847559833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566326-to-release-26.05 origin/release-26.05
cd .worktree/backport-566326-to-release-26.05
git switch --create backport-566326-to-release-26.05
git cherry-pick -x fb37e8e8bd6c8c6dd73434e565271239f27add27 d61db5aa6b86df0e8cdd242dc7eb5c8909d0be74 53bc4d6aa3a65bd08347344fa05c4d680a9d3088
```
