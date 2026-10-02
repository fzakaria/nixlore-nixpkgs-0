From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: 3.3.1 -> 3.4.0
Date: Fri, 02 Oct 2026 20:38:43 +0000
Message-ID: <567161.c5961083990@nixpkgs.nixlore.dev>
In-Reply-To: <567161@nixpkgs.nixlore.dev>
References: <567161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567161#issuecomment-5961083990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567161-to-release-26.05 origin/release-26.05
cd .worktree/backport-567161-to-release-26.05
git switch --create backport-567161-to-release-26.05
git cherry-pick -x 242978e680767dcfa382a64af341b2adabc82120
```
