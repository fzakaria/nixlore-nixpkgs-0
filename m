From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.101.0 -> 1.102.0
Date: Tue, 10 Feb 2026 22:43:56 +0000
Message-ID: <489072.c3881130425@nixpkgs.nixlore.dev>
In-Reply-To: <489072@nixpkgs.nixlore.dev>
References: <489072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489072#issuecomment-3881130425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489072-to-release-25.11 origin/release-25.11
cd .worktree/backport-489072-to-release-25.11
git switch --create backport-489072-to-release-25.11
git cherry-pick -x 64550463cc108ded111145203dde91af0fbf506c
```
