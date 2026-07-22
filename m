From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha: 2.2.10 -> 2.3.0
Date: Wed, 22 Jul 2026 08:03:48 +0000
Message-ID: <544420.c5043396961@nixpkgs.nixlore.dev>
In-Reply-To: <544420@nixpkgs.nixlore.dev>
References: <544420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544420#issuecomment-5043396961
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544420-to-release-26.05 origin/release-26.05
cd .worktree/backport-544420-to-release-26.05
git switch --create backport-544420-to-release-26.05
git cherry-pick -x 1fe77c95b1f10ba3a315d1617d58404045c19f5e
```
