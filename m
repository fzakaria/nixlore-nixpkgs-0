From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: 2.1.6 -> 2.1.7
Date: Mon, 28 Sep 2026 08:58:39 +0000
Message-ID: <567763.c5866730381@nixpkgs.nixlore.dev>
In-Reply-To: <567763@nixpkgs.nixlore.dev>
References: <567763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567763#issuecomment-5866730381
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567763-to-release-26.05 origin/release-26.05
cd .worktree/backport-567763-to-release-26.05
git switch --create backport-567763-to-release-26.05
git cherry-pick -x d88ac2ec0086682f507e3a0e80b4103f929609ea
```
