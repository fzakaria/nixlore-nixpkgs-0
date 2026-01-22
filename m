From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/labeler: fix auto-tag backport for .github/actions
Date: Thu, 22 Jan 2026 02:35:24 +0000
Message-ID: <482510.c3782180592@nixpkgs.nixlore.dev>
In-Reply-To: <482510@nixpkgs.nixlore.dev>
References: <482510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482510#issuecomment-3782180592
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482510-to-release-25.11 origin/release-25.11
cd .worktree/backport-482510-to-release-25.11
git switch --create backport-482510-to-release-25.11
git cherry-pick -x cbf9173b1792790683dc19c592a298d224d12e15
```
