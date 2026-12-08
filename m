From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.9.2 -> 3.9.3
Date: Tue, 08 Dec 2026 11:06:25 +0000
Message-ID: <599042.c7514935197@nixpkgs.nixlore.dev>
In-Reply-To: <599042@nixpkgs.nixlore.dev>
References: <599042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599042#issuecomment-7514935197
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599042-to-release-26.05 origin/release-26.05
cd .worktree/backport-599042-to-release-26.05
git switch --create backport-599042-to-release-26.05
git cherry-pick -x 2b1340b3b9926d2e1837e8e617acd7afcb5dd5dc
```
